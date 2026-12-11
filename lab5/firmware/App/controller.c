#include "app.h"
#include "bsp.h"
#include "lid.h"
#include <string.h>
Q_DEFINE_THIS_MODULE("Controller")
enum { HOUSE_MS = 10 };
typedef struct {
    PerfStat stat[ST_COUNT], reaction, command;
    Jitter imu, ntc;
    uint64_t first_imu, first_ntc;
    uint32_t commands, probes, errors, oversized, saves;
} Metrics;
typedef struct {
    Metrics m;
    uint64_t window, busy;
    uint32_t period, scenario, drops, ores, event_drops, rx, stack, heap_attempts;
} Report;
_Static_assert(sizeof(Report) <= SNAP_BYTES, "frozen report fits large pool block");
typedef struct {
    QActive super;
    QTimeEvt house, timeout;
    Journal journal;
    Metrics m;
    LidState lid;
    SaveEvt *scratch;
    uint64_t boot, phase, end, next_status, next_save;
    uint32_t period_ms, generation, save_token, active_token, rx_base, ore_base, event_base,
        next_seconds, next_house_ms;
    uint16_t cursor, tag;
    uint8_t scenario, stream, ready, failures, temperature_count, status_pending;
    int16_t temperature;
    int8_t temperature_band;
    IoStatus mpu, ntc, flash;
    uint32_t norm;
    bool impact_armed, temperature_reported, automatic, save_pending, want_save, finished, announce,
        status_tx;
} Controller;
enum { STREAM_REPORT = 1, STREAM_LOG, STATUS_TAG = UINT16_MAX - 1U, STARTUP_TAG = UINT16_MAX };
static Controller self;
QActive *const AO_Controller = &self.super;
static QState Controller_initial(Controller *, void const *);
static QState Controller_root(Controller *, QEvt const *);
static QState Controller_starting(Controller *, QEvt const *);
static QState Controller_s1(Controller *, QEvt const *);
static QState Controller_s2(Controller *, QEvt const *);
static QState Controller_s3(Controller *, QEvt const *);
static QEvt const verify = QEVT_INITIALIZER(VERIFY_SIG);
static char const *const stat_names[] = {"imu",   "ntc",     "lid",       "command",    "storage",
                                         "event", "uart_tx", "loop_work", "loop_period"};
void Controller_ctor(void) {
    Controller *me = &self;
    QActive_ctor(&me->super, Q_STATE_CAST(&Controller_initial));
    QTimeEvt_ctorX(&me->house, &me->super, HOUSE_SIG, 0);
    QTimeEvt_ctorX(&me->timeout, &me->super, OP_TIMEOUT_SIG, 0);
    me->period_ms = 20;
    me->impact_armed = true;
    me->mpu = me->ntc = me->flash = IO_BUS;
    me->boot = bsp_now();
    me->end = UINT64_MAX;
}
static void send(Text *t) {
    text_append(t, "\r\n");
    app_text(NULL, 0, t);
}
static void event_text(Text *t, Event const *e, char const *prefix) {
    text_start(t, prefix);
    text_key(t, " seq=", e->sequence);
    text_key(t, " t_ms=", e->time_ms);
    text_append(t, " type=");
    text_append(t, event_name(e->kind));
    text_append(t, " value=");
    text_i32(t, e->value);
    text_append(t, " crc=OK");
}
static void add_event(Controller *me, EventKind kind, int32_t value) {
    Event e = journal_append(&me->journal, (bsp_now() - me->boot) / 1000U, kind, value);
    Text t;
    event_text(&t, &e, "EVENT");
    send(&t);
}
static __attribute__((noinline, noclone)) bool status(Controller *me, bool receipt) {
    Text t;
    text_start(&t, receipt ? "CMD received=\"status\"\r\n> STATUS" : "STATUS");
    text_key(&t, " t_us=", bsp_now());
    text_append(&t, " mpu=");
    text_append(&t, io_status_name(me->mpu));
    text_key(&t, " norm_mg=", me->norm);
    text_append(&t, " ntc=");
    text_append(&t, io_status_name(me->ntc));
    text_append(&t, " temp_c10=");
    text_i32(&t, me->temperature);
    text_append(&t, me->lid.stable_open ? " lid=OPEN" : " lid=CLOSED");
    text_key(&t, " records=", me->journal.count);
    text_key(&t, " seq=", me->journal.sequence);
    if (receipt) {
        text_append(&t, "\r\n");
        return app_try_text(&me->super, STATUS_TAG, &t);
    }
    send(&t);
    return true;
}
static void phase(Controller *me, unsigned scenario) {
    me->scenario = scenario;
    me->m = (Metrics){.first_imu = me->m.first_imu, .first_ntc = me->m.first_ntc};
    me->phase = bsp_now();
    me->end = me->next_seconds ? me->phase + (uint64_t)me->next_seconds * 1000000U : UINT64_MAX;
    me->next_status = me->phase + 1000000U;
    me->next_save = me->phase + (scenario == 3 ? 500000U : 10000000U);
    me->rx_base = bsp_rx_dropped();
    me->ore_base = bsp_rx_ore();
    me->event_base = bsp_event_dropped();
    bsp_phase();
    bsp_probe(4, scenario == 3);
    if (!me->announce)
        app_post(AO_Sensor, PHASE_SIG, me->phase, me->period_ms, scenario);
    Text t;
    text_start(&t, "RUN");
    text_key(&t, " scenario=S", scenario);
    text_key(&t, " seconds=", me->next_seconds);
    text_key(&t, " t_us=", me->phase);
    text_append(&t, " domain=" APP_DOMAIN);
    send(&t);
    if (me->announce) {
        text_start(&t, "CONSOLE_READY input_echo=ON backspace=ON\r\n> ");
        app_text(&me->super, STARTUP_TAG, &t);
    }
}
static void save(Controller *me) {
    if (me->save_pending || me->scratch) {
        me->want_save = true;
        return;
    }
    SaveEvt *r = Q_NEW_X(SaveEvt, 0, SAVE_SIG);
    if (!r) {
        me->want_save = true;
        return;
    }
    r->token = ++me->save_token;
    me->active_token = r->token;
    /* Freeze the layout here; Logger computes its private CRC in <=32-byte
     * programming chunks, below Sensor's native priority. */
    image_layout(r->image, &me->journal, me->generation + 1);
    me->save_pending = true;
    me->want_save = false;
    QACTIVE_POST(AO_Logger, &r->super, &me->super);
}
static void perf_line(Text *t, char const *name, PerfStat const *p) {
    perf_format(t, "STAT name=", name, p);
}
static void jitter_line(Text *t, char const *name, Jitter const *j, bool hist) {
    text_start(t, hist ? "HIST name=" : "JITTER name=");
    text_append(t, name);
    if (hist) {
        for (unsigned i = 0; i < 6; ++i)
            text_key(t, " ", j->bins[i]);
        return;
    }
    text_key(t, " n=", j->count);
    text_append(t, " min_us=");
    text_i32(t, j->min);
    text_append(t, " max_us=");
    text_i32(t, j->max);
    text_key(t, " avg_abs_us=", j->count ? j->absolute_sum / j->count : 0);
    text_key(t, " missed=", j->missed);
}
static bool stream_line(Controller *me, Text *t) {
    unsigned line = me->cursor++;
    if (me->stream == STREAM_LOG) {
        Journal const *j = (Journal const *)me->scratch->image;
        if (!line) {
            text_start(t, "LOG_BEGIN");
            text_key(t, " count=", j->count);
        } else if (line <= j->count) {
            Event e;
            Q_ASSERT(journal_get(j, line - 1, &e));
            event_text(t, &e, "RECORD");
        } else if (line == j->count + 1U)
            text_start(t, "LOG_END");
        else
            return false;
    } else {
        Report const *r = (Report const *)me->scratch->image;
        if (!line) {
            text_start(t, "REPORT build=");
            text_append(t, bsp_build());
            text_key(t, " scenario=S", r->scenario);
            text_key(t, " window_us=", r->window);
            text_key(t, " imu_period_us=", r->period);
        } else if (line <= ST_COUNT)
            perf_line(t, stat_names[line - 1], &r->m.stat[line - 1]);
        else
            switch (line) {
            case 10:
                perf_line(t, "probe_latency", &r->m.reaction);
                break;
            case 11:
                perf_line(t, "command_latency", &r->m.command);
                break;
            case 12:
            case 13:
                jitter_line(t, "imu", &r->m.imu, line == 13);
                break;
            case 14:
            case 15:
                jitter_line(t, "ntc", &r->m.ntc, line == 15);
                break;
            case 16:
                text_start(t, "LOAD");
                text_key(t, " busy_us=", r->busy);
                text_key(t, " window_us=", r->window);
                text_key(t, " permille=", r->window ? r->busy * 1000U / r->window : 0);
                break;
            case 17:
                text_start(t, "MEM");
                text_key(t, " stack_used=", r->stack);
                text_key(t, " heap_attempts=", r->heap_attempts);
                text_append(t, " heap_used=0 stack_reserved=1024");
                text_key(t, " rx_bytes=", r->rx);
                text_key(t, " journal_bytes=", sizeof(Journal));
                text_key(t, " snapshot_bytes=", SNAP_BYTES);
                break;
            case 18:
                text_start(t, "COUNTS");
                text_key(t, " commands=", r->m.commands);
                text_key(t, " rx_dropped=", r->drops);
                text_key(t, " rx_ore=", r->ores);
                text_key(t, " probes=", r->m.probes);
                text_key(t, " event_dropped=", r->event_drops);
                text_key(t, " sensor_errors=", r->m.errors);
                text_key(t, " oversized_commands=", r->m.oversized);
                text_key(t, " saves=", r->m.saves);
                break;
            case 19:
                text_start(t, "STARTUP");
                text_key(t, " first_imu_us=", r->m.first_imu);
                text_key(t, " first_ntc_us=", r->m.first_ntc);
                break;
            case 20:
                text_start(t, "END_REPORT");
                break;
            default:
                return false;
            }
    }
    text_append(t, "\r\n");
    return true;
}
static void stream_next(Controller *me) {
    Text t;
    if (stream_line(me, &t))
        app_text(&me->super, me->tag, &t);
    else {
        QF_gc(&me->scratch->super);
        me->scratch = NULL;
        me->stream = 0;
    }
}
static bool begin_stream(Controller *me, unsigned kind) {
    if (me->scratch) {
        app_line("ERROR busy");
        return false;
    }
    me->scratch = Q_NEW_X(SaveEvt, 0, RESET_SIG);
    if (!me->scratch) {
        app_line("ERROR busy");
        return false;
    }
    me->stream = kind;
    me->cursor = 0;
    ++me->tag;
    if (kind == STREAM_LOG)
        memcpy(me->scratch->image, &me->journal, sizeof(Journal));
    else {
        Report *r = (Report *)me->scratch->image;
        uint64_t window = bsp_now() - me->phase;
        *r = (Report){.m = me->m,
                      .window = window,
                      .busy = bsp_busy(window),
                      .period = me->period_ms * 1000U,
                      .scenario = me->scenario,
                      .drops = bsp_rx_dropped() - me->rx_base,
                      .ores = bsp_rx_ore() - me->ore_base,
                      .event_drops = bsp_event_dropped() - me->event_base,
                      .rx = bsp_rx(),
                      .stack = bsp_stack(),
                      .heap_attempts = bsp_heap_attempts()};
    }
    stream_next(me);
    return true;
}
static QState go(Controller *me, unsigned s) {
    if (s == 2)
        return Q_TRAN(&Controller_s2);
    if (s == 3)
        return Q_TRAN(&Controller_s3);
    return Q_TRAN(&Controller_s1);
}
static unsigned decimal(char const *s) {
    unsigned n = 0;
    if (!*s)
        return 0;
    while (*s >= '0' && *s <= '9' && n <= 100000U)
        n = n * 10U + (unsigned)(*s++ - '0');
    return *s ? 0 : n;
}
static void sample(Controller *me, SampleEvt const *r) {
    bool measured = r->at >= me->phase && !me->finished;
    if (r->kind) {
        me->ntc = r->status;
        me->temperature = r->temperature;
        me->ready |= 4;
        if (me->ntc == IO_OK) {
            if (!me->m.first_ntc)
                me->m.first_ntc = r->at + r->duration;
            int8_t band = r->temperature < 50 ? -1 : r->temperature > 300 ? 1 : 0;
            if (band != me->temperature_band) {
                me->temperature_count = 0;
                me->temperature_reported = false;
                me->temperature_band = band;
            }
            if (band && me->temperature_count < 3)
                ++me->temperature_count;
            if (band && me->temperature_count == 3 && !me->temperature_reported) {
                me->temperature_reported = true;
                add_event(me, EVENT_TEMPERATURE, me->temperature);
            }
        } else {
            me->temperature_band = me->temperature_count = 0;
            me->temperature_reported = false;
        }
        if (measured) {
            perf_add(&me->m.stat[ST_NTC], r->duration);
            jitter_add(&me->m.ntc, r->at, 1000000, r->missed);
        }
    } else {
        me->mpu = r->status;
        if (me->mpu == IO_OK) {
            me->norm = r->norm;
            if (!me->m.first_imu)
                me->m.first_imu = r->at + r->duration;
            if (me->failures >= 3)
                add_event(me, EVENT_SENSOR_RECOVERED, 0);
            me->failures = 0;
            if (me->norm < 1800)
                me->impact_armed = true;
            if (me->impact_armed && me->norm >= 2000) {
                me->impact_armed = false;
                add_event(me, EVENT_IMPACT, me->norm);
            }
        } else {
            if (measured)
                ++me->m.errors;
            if (me->failures < 3 && ++me->failures == 3)
                add_event(me, EVENT_SENSOR_FAULT, me->mpu);
        }
        if (measured) {
            perf_add(&me->m.stat[ST_IMU], r->duration);
            jitter_add(&me->m.imu, r->at, me->period_ms * 1000U, r->missed);
        }
    }
}
static QState Controller_initial(Controller *me, void const *p) {
    (void)p;
    return Q_TRAN(&Controller_starting);
}
/* Keep formatting frames outside the common HSM paths. In particular, a
 * SAMPLE must not reserve a second 192-byte text buffer in Controller_root. */
static __attribute__((noinline)) void reaction_line(uint64_t at, DataEvt const *r) {
    Text t;
    text_start(&t, "EVT");
    text_key(&t, " t_us=", at);
    text_key(&t, " event_us=", r->at);
    text_key(&t, " latency_us=", at - r->at);
    text_append(&t, " name=probe_reaction source=PA9");
    send(&t);
}
static __attribute__((noinline)) void save_line(Controller const *me, DataEvt const *r) {
    Text t;
    text_start(&t, "SAVE");
    text_key(&t, " t_us=", r->at);
    text_key(&t, " duration_us=", r->a);
    text_append(&t, " status=");
    text_append(&t, io_status_name(me->flash));
    text_key(&t, " generation=", me->generation);
    send(&t);
}
static __attribute__((noinline)) void injection_line(unsigned f) {
    Text t;
    text_start(&t, "INJECTION duration_ms=3000 status=");
    text_append(&t, io_status_name(f));
    send(&t);
}
static __attribute__((noinline)) void selftest_line(Controller const *me) {
    Text t;
    text_start(&t, "SELFTEST mpu=");
    text_append(&t, io_status_name(me->mpu));
    text_append(&t, " ntc=");
    text_append(&t, io_status_name(me->ntc));
    text_append(&t, me->lid.stable_open ? " lid=OPEN" : " lid=CLOSED");
    text_append(&t, " flash=");
    text_append(&t, io_status_name(me->flash));
    text_append(&t, " mpu_range_g=4");
    send(&t);
}
static QState Controller_root(Controller *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        QActive_subscribe(&me->super, SAMPLE_SIG);
        QActive_subscribe(&me->super, ALARM_SIG);
        lid_init(&me->lid, bsp_lid(), bsp_ms());
        bsp_lid_led(me->lid.stable_open);
        me->next_house_ms = bsp_ms() + HOUSE_MS;
        QTimeEvt_armX(&me->house, app_ms(HOUSE_MS), 0);
        return Q_HANDLED();
    case SAMPLE_SIG:
        sample(me, Q_EVT_CAST(SampleEvt));
        return Q_HANDLED();
    case HOUSE_SIG: {
        uint64_t at = bsp_now();
        uint32_t now = bsp_ms();
        (void)app_advance(now, &me->next_house_ms, HOUSE_MS);
        (void)QTimeEvt_rearm(&me->house, app_ms(me->next_house_ms - now));
        if (lid_update(&me->lid, bsp_lid(), now)) {
            bsp_lid_led(me->lid.stable_open);
            if (me->lid.stable_open)
                add_event(me, EVENT_LID, 1);
        }
        if (!me->finished)
            perf_add(&me->m.stat[ST_LID], (uint32_t)(bsp_now() - at));
        if (me->ready != 7)
            return Q_HANDLED();
        if (me->status_pending && !me->status_tx && !me->announce)
            me->status_tx = status(me, true);
        if (at >= me->end && !me->stream && !me->finished) {
            me->finished = begin_stream(me, STREAM_REPORT);
            bsp_probe(4, false);
            return Q_HANDLED();
        }
        if (me->scenario >= 2 && !me->finished && at >= me->next_status) {
            me->next_status += 1000000U;
            (void)status(me, false);
        }
        if (me->scenario >= 2 && !me->finished && at >= me->next_save &&
            (me->scenario != 3 || me->m.saves < 35)) {
            me->next_save += me->scenario == 3 ? 1500000U : 10000000U;
            save(me);
        }
        if (me->want_save && !me->save_pending && !me->scratch && !me->finished)
            save(me);
        return Q_HANDLED();
    }
    case PROBE_SIG: {
        uint64_t at = bsp_now();
        DataEvt const *r = Q_EVT_CAST(DataEvt);
        bsp_probe(3, true);
        perf_add(&me->m.reaction, (uint32_t)(at - r->at));
        ++me->m.probes;
        bsp_probe(3, false);
        reaction_line(at, r);
        perf_add(&me->m.stat[ST_EVENT], (uint32_t)(bsp_now() - at));
        return Q_HANDLED();
    }
    case SAVE_DONE_SIG: {
        DataEvt const *r = Q_EVT_CAST(DataEvt);
        if (r->d != me->active_token) {
            app_line("LATE_IGNORED");
            return Q_HANDLED();
        }
        me->save_pending = false;
        me->flash = r->c;
        if (me->flash == IO_OK) {
            me->generation = r->b;
            ++me->m.saves;
        }
        perf_add(&me->m.stat[ST_STORAGE], r->a);
        save_line(me, r);
        return Q_HANDLED();
    }
    case STATUS_RX_SIG: {
        BspStatusBatch batch;
        bsp_status_take(&batch);
        uint64_t at = bsp_now();
        uint32_t oldest = (uint32_t)(at - batch.first);
        uint32_t newest = oldest - batch.last_offset;
        if (batch.count) {
            PerfStat *p = &me->m.command;
            if (!p->count || newest < p->min)
                p->min = newest;
            if (oldest > p->max)
                p->max = oldest;
            p->sum += (uint64_t)oldest * batch.count - batch.offset_sum;
            p->count += batch.count;
            me->m.commands += batch.count;
            me->status_pending += batch.count;
            perf_add(&me->m.stat[ST_COMMAND], (uint32_t)(bsp_now() - at));
        }
        return Q_HANDLED();
    }
    case TX_ACK_SIG:
        if (Q_EVT_CAST(DataEvt)->a == STATUS_TAG) {
            me->status_tx = false;
            if (!Q_EVT_CAST(DataEvt)->b) {
                Q_ASSERT(me->status_pending);
                --me->status_pending;
                bsp_status_done();
            }
            return Q_HANDLED();
        }
        if (me->announce && Q_EVT_CAST(DataEvt)->a == STARTUP_TAG) {
            Q_ASSERT(!Q_EVT_CAST(DataEvt)->b);
            me->announce = false;
            app_post(AO_Sensor, PHASE_SIG, bsp_now(), me->period_ms, 0);
            return Q_HANDLED();
        }
        if (me->stream && Q_EVT_CAST(DataEvt)->a == me->tag) {
            stream_next(me);
            if (!me->stream && me->finished) {
                unsigned next = me->automatic && me->scenario < 3 ? me->scenario + 1 : 1;
                bool done = !(me->automatic && me->scenario < 3);
                me->next_seconds = done ? 0 : 60;
                me->finished = false;
                if (done) {
                    me->automatic = false;
                    app_line("DONE suite_finished=1 monitoring=S1 auto_reports_saved_in_uart=1");
                }
                return go(me, next);
            }
        }
        return Q_HANDLED();
    case COMMAND_SIG: {
        LineEvt const *r = Q_EVT_CAST(LineEvt);
        uint64_t at = bsp_now();
        ++me->m.commands;
        perf_add(&me->m.command, (uint32_t)(at - r->at));
        if (r->invalid) {
            if (r->invalid == 2)
                ++me->m.oversized;
            return Q_HANDLED();
        }
        char const *cmd = r->line;
        if (!strcmp(cmd, "status"))
            (void)status(me, false);
        else if (!strcmp(cmd, "log"))
            begin_stream(me, STREAM_LOG);
        else if (!strcmp(cmd, "stats"))
            begin_stream(me, STREAM_REPORT);
        else if (!strcmp(cmd, "save"))
            save(me);
        else if (!strcmp(cmd, "verify"))
            QACTIVE_POST(AO_Logger, &verify, &me->super);
        else if (!strcmp(cmd, "auto off")) {
            me->automatic = false;
            me->end = UINT64_MAX;
        } else if (!strcmp(cmd, "s1") || !strcmp(cmd, "s2") || !strcmp(cmd, "s3") ||
                   !strcmp(cmd, "suite") || !strcmp(cmd, "soak")) {
            if (me->save_pending || me->stream) {
                app_line("ERROR busy");
                return Q_HANDLED();
            }
            me->automatic = !strcmp(cmd, "suite");
            me->next_seconds = !strcmp(cmd, "soak") ? 3600 : 60;
            return go(me, !strcmp(cmd, "soak")             ? 2
                          : cmd[1] >= '1' && cmd[1] <= '3' ? (unsigned)(cmd[1] - '0')
                                                           : 1);
        } else if (!strncmp(cmd, "period ", 7)) {
            unsigned n = decimal(cmd + 7);
            if (n && n <= 1000) {
                me->period_ms = n;
                me->m.imu = (Jitter){0};
                app_post(AO_Sensor, PHASE_SIG, at, n, 0);
            }
        } else if (!strcmp(cmd, "fault nack") || !strcmp(cmd, "fault timeout")) {
            unsigned f = !strcmp(cmd + 6, "nack") ? IO_NACK : IO_TIMEOUT;
            app_post(AO_Bus, COMMAND_SIG, at, f, 3000);
            injection_line(f);
        } else if (!strcmp(cmd, "qp alarm")) {
            QEvt *a = Q_NEW(QEvt, ALARM_SIG);
            QACTIVE_PUBLISH(a, &me->super);
        } else if (!strcmp(cmd, "qp late")) {
            if (me->save_pending || me->scratch) {
                app_line("ERROR busy");
                return Q_HANDLED();
            }
            save(me);
            QTimeEvt_armX(&me->timeout, app_ms(5), 0);
        } else if (!strcmp(cmd, "tasks") || !strcmp(cmd, "qstat") || !strcmp(cmd, "os bench")) {
        } else
            app_line("ERROR: see README");
        perf_add(&me->m.stat[ST_COMMAND], (uint32_t)(bsp_now() - at));
        return Q_HANDLED();
    }
    case OP_TIMEOUT_SIG: {
        uint32_t old = me->active_token;
        ++me->active_token;
        me->save_pending = false;
        app_post(AO_Logger, CANCEL_SIG, bsp_now(), old, 0);
        app_line("OP_TIMEOUT cancelled=1");
        return Q_HANDLED();
    }
    case ALARM_SIG:
        QACTIVE_POST(AO_Logger, e, &me->super);
        return Q_HANDLED();
    default:
        return Q_SUPER(&QHsm_top);
    }
}
static QState Controller_starting(Controller *me, QEvt const *e) {
    switch (e->sig) {
    case SENSOR_READY_SIG:
        me->ready |= 1;
        me->mpu = Q_EVT_CAST(DataEvt)->a;
        break;
    case FLASH_READY_SIG:
        me->ready |= 2;
        me->flash = Q_EVT_CAST(DataEvt)->a;
        me->generation = Q_EVT_CAST(DataEvt)->b;
        break;
    case SAMPLE_SIG:
        sample(me, Q_EVT_CAST(SampleEvt));
        break;
    default:
        return Q_SUPER(&Controller_root);
    }
    if (me->ready == 7) {
        selftest_line(me);
        me->announce = true;
        return Q_TRAN(&Controller_s1);
    }
    return Q_HANDLED();
}
static QState Controller_s1(Controller *me, QEvt const *e) {
    if (e->sig == Q_ENTRY_SIG) {
        phase(me, 1);
        return Q_HANDLED();
    }
    return Q_SUPER(&Controller_root);
}
static QState Controller_s2(Controller *me, QEvt const *e) {
    if (e->sig == Q_ENTRY_SIG) {
        phase(me, 2);
        return Q_HANDLED();
    }
    return Q_SUPER(&Controller_root);
}
static QState Controller_s3(Controller *me, QEvt const *e) {
    if (e->sig == Q_ENTRY_SIG) {
        phase(me, 3);
        return Q_HANDLED();
    }
    return Q_SUPER(&Controller_root);
}
