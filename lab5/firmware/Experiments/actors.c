/* Isolated negative controls, not the normal product AO layer. */
#include "app.h"
#include "bsp.h"
#include "experiments.h"
#include <string.h>
Q_DEFINE_THIS_MODULE("Experiment")
#ifndef LR5_EXPERIMENT
#define LR5_EXPERIMENT XP_OWNER
#endif
typedef struct {
    QActive super;
    QTimeEvt timer, period;
    QEQueue deferred;
    QEvtPtr def_store[6];
    BspSpi spi;
    uint8_t bytes[3];
    uint64_t at, end, sent, cancel_at;
    PerfStat wait, access;
    Jitter jitter;
    uint32_t role, client, op, stage, count, handled, token;
} Actor;
static Actor logger, sensor, controller, bus;
QActive *const AO_Logger = &logger.super, *const AO_Sensor = &sensor.super,
               *const AO_Controller = &controller.super, *const AO_Bus = &bus.super;
static QState Actor_initial(Actor *, void const *);
static QState Actor_ready(Actor *, QEvt const *);
static QState Actor_idle(Actor *, QEvt const *);
static QState Actor_busy(Actor *, QEvt const *);
static QEvt const step = QEVT_INITIALIZER(STEP_SIG), query = QEVT_INITIALIZER(FLASH_READY_SIG);
static QActive *destination(unsigned p) {
    switch (p) {
    case 1:
        return AO_Logger;
    case 2:
        return AO_Console;
    case 3:
        return AO_Sensor;
    case 4:
        return AO_Controller;
    default:
        return AO_Bus;
    }
}
static void spin(unsigned us) {
    uint64_t at = bsp_now();
    while (bsp_now() - at < us) {
    }
}
static void say(char const *prefix, uint32_t a, uint32_t b, uint32_t c) {
    Text t;
    text_start(&t, prefix);
    text_key(&t, " a=", a);
    text_key(&t, " b=", b);
    text_key(&t, " c=", c);
    text_append(&t, "\r\n");
    app_text(NULL, 0, &t);
}
static void ask(Actor *me, unsigned op) { app_post(AO_Bus, BUS_REQ_SIG, bsp_now(), op, me->role); }
static void spi(Actor *me, unsigned op) {
    bsp_spi_begin(&me->spi, op, op == 0x20 ? 0x7FC000 : 0, NULL, me->bytes,
                  op == 0x9f ? 3
                  : op == 5  ? 1
                             : 0);
    QACTIVE_POST(&me->super, &step, &me->super);
}
static bool more(Actor *me) {
    int p = bsp_spi_step(&me->spi);
    if (p == BSP_MORE)
        QACTIVE_POST(&me->super, &step, &me->super);
    else if (p == BSP_WAIT)
        QTimeEvt_armX(&me->timer, app_ms(1), 0);
    return p != BSP_DONE;
}
static void ctor(Actor *me, unsigned role) {
    QActive_ctor(&me->super, Q_STATE_CAST(&Actor_initial));
    me->role = role;
    QTimeEvt_ctorX(&me->timer, &me->super, STEP_SIG, 0);
    QTimeEvt_ctorX(&me->period, &me->super, PERIOD_SIG, 0);
    QEQueue_init(&me->deferred, me->def_store, Q_DIM(me->def_store));
}
static QState Actor_initial(Actor *me, void const *p) {
    (void)p;
    return Q_TRAN(&Actor_idle);
}
static QState Actor_ready(Actor *me, QEvt const *e) {
    switch (e->sig) {
    case ALARM_SIG:
        say("ALARM_LATENCY", bsp_now() - Q_EVT_CAST(DataEvt)->at, me->role, 0);
        return Q_HANDLED();
    case PROBE_SIG:
        say("PROBE_LATENCY", bsp_now() - Q_EVT_CAST(DataEvt)->at, me->role, 0);
        bsp_probe(3, true);
        bsp_probe(3, false);
        return Q_HANDLED();
    case BENCH_SIG:
        ++me->handled;
        return Q_HANDLED();
    case FLASH_READY_SIG:
        if (me->role == AO_LOGGER) {
            uint32_t free = QF_getPoolFree(1);
            app_post(AO_Controller, CAPTURE_DONE_SIG, bsp_now(), me->handled, free);
        }
        return Q_HANDLED();
    case COMMAND_SIG:
        if (me->role == AO_CONTROLLER && !strcmp(Q_EVT_CAST(LineEvt)->line, "run"))
            app_post(AO_Controller, RESET_SIG, bsp_now(), 0, 0);
        return Q_HANDLED();
    default:
        return Q_SUPER(&QHsm_top);
    }
}
__attribute__((noinline)) static void overflow_stack(void) {
    volatile uint32_t local[96];
    for (unsigned i = 0; i < Q_DIM(local); ++i)
        local[i] = i + 1;
    app_post(AO_Controller, CAPTURE_DONE_SIG, bsp_now(), local[20], 0);
}
static QState Actor_idle(Actor *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        if (me->role == AO_CONTROLLER && !me->count)
            QTimeEvt_armX(&me->timer, app_ms(1), 0);
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    case STEP_SIG:
        if (me->role == AO_CONTROLLER && !me->count) {
            me->count = 1;
            say("DIAG_READY", LR5_EXPERIMENT, 0, 0);
        }
        return Q_HANDLED();
    case RESET_SIG: {
        if (me->role == AO_LOGGER) {
            me->stage = 0;
            return Q_TRAN(&Actor_busy);
        }
        if (me->role == AO_SENSOR) {
            me->count = 0;
            me->wait = me->access = (PerfStat){0};
            me->jitter = (Jitter){0};
            if (LR5_EXPERIMENT == XP_STARVE || LR5_EXPERIMENT == XP_STACK)
                return Q_TRAN(&Actor_busy);
            QTimeEvt_armX(&me->period, app_ms(5), app_ms(20));
            return Q_HANDLED();
        }
        if (me->role != AO_CONTROLLER)
            return Q_HANDLED();
        me->at = bsp_now();
        ++me->token;
        me->cancel_at = 0;
        bsp_probe(4, true);
        if (LR5_EXPERIMENT == XP_QUEUE_STRICT || LR5_EXPERIMENT == XP_QUEUE_MARGIN ||
            LR5_EXPERIMENT == XP_POOL_MARGIN) {
            QTimeEvt_armX(&me->timer, app_ms(1), 0);
            me->op = 30;
            return Q_TRAN(&Actor_busy);
        }
        if (LR5_EXPERIMENT == XP_POOL_STRICT) {
            QTimeEvt_armX(&me->timer, app_ms(1), 0);
            me->op = 31;
            return Q_TRAN(&Actor_busy);
        }
        if (LR5_EXPERIMENT == XP_STARVE || LR5_EXPERIMENT == XP_STACK) {
            app_post(AO_Sensor, RESET_SIG, bsp_now(), 0, 0);
            return Q_HANDLED();
        }
        if (LR5_EXPERIMENT == XP_CONTROLLER_CHUNKS || LR5_EXPERIMENT == XP_CONTROLLER_RTC) {
            me->end = bsp_now() + 40000;
            me->op = 4;
            bsp_probe(2, true);
            QACTIVE_POST(&me->super, &step, &me->super);
            return Q_TRAN(&Actor_busy);
        }
        app_post(AO_Logger, RESET_SIG, bsp_now(), 0, 0);
        if (LR5_EXPERIMENT <= XP_BUS_BLOCK && LR5_EXPERIMENT != XP_LOGGER_BLOCK)
            app_post(AO_Sensor, RESET_SIG, bsp_now(), 0, 0);
        me->op = 2;
        QTimeEvt_armX(&me->timer,
                      app_ms(LR5_EXPERIMENT == XP_CHUNKS || LR5_EXPERIMENT == XP_LONG_RTC ? 5 : 10),
                      0);
        return Q_TRAN(&Actor_busy);
    }
    case BUS_REQ_SIG:
        if (me->role == AO_BUS) {
            DataEvt const *r = Q_EVT_CAST(DataEvt);
            me->sent = r->at;
            me->client = r->b;
            me->op = r->a;
            me->stage = 0;
            me->at = bsp_now();
            if (LR5_EXPERIMENT == XP_BUS_BLOCK)
                vTaskDelay(app_ms(5));
            spi(me, me->op == 0x20 ? 6 : me->op);
            return Q_TRAN(&Actor_busy);
        }
        return Q_HANDLED();
    case PERIOD_SIG:
        if (me->role == AO_SENSOR) {
            if (me->count >= 20)
                return Q_HANDLED();
            uint64_t at = bsp_now();
            uint32_t missed = me->at && at - me->at > 20000U ? (at - me->at) / 20000U - 1U : 0;
            jitter_add(&me->jitter, at, 20000, missed);
            me->at = at;
            if (LR5_EXPERIMENT == XP_MUTEX) {
                uint32_t wait, wall = bsp_xp_bad_read(&wait);
                perf_add(&me->access, wait);
                perf_add(&me->wait, wall);
                if (++me->count == 20) {
                    QTimeEvt_disarm(&me->period);
                    say("RESOURCE_MUTEX", me->wait.max, me->access.max, me->jitter.missed);
                    app_line("DIAG_DONE");
                }
                return Q_HANDLED();
            }
            ask(me, 0x9f);
            return Q_TRAN(&Actor_busy);
        }
        return Q_HANDLED();
    case CANCEL_SIG:
        say("CANCEL_IDLE", bsp_now() - Q_EVT_CAST(DataEvt)->at, 0, 0);
        return Q_HANDLED();
    default:
        return Q_SUPER(&Actor_ready);
    }
}
static __attribute__((noinline)) void overflow_line(Actor const *me, DataEvt const *r) {
    Text t;
    text_start(&t, "OVERFLOW");
    text_key(&t, " accepted=", me->client);
    text_key(&t, " lost=", me->stage);
    text_key(&t, " handled=", r->a);
    text_key(&t, " pool_free=", r->b);
    text_append(&t, "\r\n");
    app_text(NULL, 0, &t);
}
static QState Actor_busy(Actor *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        if (me->role == AO_SENSOR && (LR5_EXPERIMENT == XP_STARVE || LR5_EXPERIMENT == XP_STACK)) {
            if (LR5_EXPERIMENT == XP_STACK)
                overflow_stack();
            else {
                me->at = bsp_now();
                me->end = me->at + 100000U;
                bsp_phase();
                QACTIVE_POST(&me->super, &step, &me->super);
            }
        }
        if (me->role == AO_LOGGER) {
            me->at = bsp_now();
            bsp_probe(2, true);
            if (LR5_EXPERIMENT == XP_CHUNKS || LR5_EXPERIMENT == XP_LONG_RTC) {
                me->end = me->at + 40000;
                QACTIVE_POST(&me->super, &step, &me->super);
            } else if (LR5_EXPERIMENT == XP_MUTEX) {
                bsp_xp_bad_write();
                bsp_probe(2, false);
                say("LOGGER_DONE", bsp_now() - me->at, 0, 0);
            } else
                ask(me, 0x20);
        }
        return Q_HANDLED();
    case BUS_REQ_SIG:
        Q_ASSERT(QActive_defer(&me->super, &me->deferred, e));
        return Q_HANDLED();
    case PERIOD_SIG:
        ++me->jitter.missed;
        return Q_HANDLED();
    case BUS_DONE_SIG:
        if (me->role == AO_SENSOR) {
            DataEvt const *r = Q_EVT_CAST(DataEvt);
            perf_add(&me->wait, bsp_now() - r->at);
            perf_add(&me->access, r->c);
            if (++me->count == 20) {
                QTimeEvt_disarm(&me->period);
                say("RESOURCE_OWNER", me->wait.max, me->access.max, me->jitter.missed);
                app_line("DIAG_DONE");
            }
            return Q_TRAN(&Actor_idle);
        }
        if (me->role == AO_LOGGER) {
            if (!me->stage++) {
                if (LR5_EXPERIMENT == XP_LOGGER_BLOCK) {
                    uint8_t busy = 1;
                    while (busy & 1) {
                        BspSpi t;
                        bsp_spi_begin(&t, 5, 0, NULL, &busy, 1);
                        while (bsp_spi_step(&t) != BSP_DONE)
                            vTaskDelay(1);
                        if (busy & 1)
                            vTaskDelay(1);
                    }
                    bsp_probe(2, false);
                    say("LOGGER_DONE", bsp_now() - me->at, 0, 0);
                    app_line("DIAG_DONE");
                    return Q_TRAN(&Actor_idle);
                }
            } else if (!(Q_EVT_CAST(DataEvt)->b & 1)) {
                bsp_probe(2, false);
                say("LOGGER_DONE", bsp_now() - me->at, 0, 0);
                return Q_TRAN(&Actor_idle);
            }
            QTimeEvt_armX(&me->timer, app_ms(1), 0);
            return Q_HANDLED();
        }
        return Q_HANDLED();
    case STEP_SIG:
        if (me->role == AO_SENSOR) {
            if (bsp_now() < me->end) {
                QACTIVE_POST(&me->super, &step, &me->super);
                return Q_HANDLED();
            }
            uint32_t duration = bsp_now() - me->at;
            say("STARVATION", duration, bsp_busy(duration), 0);
            app_line("DIAG_DONE");
            return Q_TRAN(&Actor_idle);
        }
        if (me->role == AO_BUS) {
            if (more(me))
                return Q_HANDLED();
            if (me->op == 0x20 && !me->stage++) {
                spi(me, 0x20);
                return Q_HANDLED();
            }
            DataEvt *r = Q_NEW(DataEvt, BUS_DONE_SIG);
            r->at = me->sent;
            r->a = me->spi.status;
            r->b = me->bytes[0];
            r->c = me->at - me->sent;
            r->d = 0;
            QACTIVE_POST(destination(me->client), &r->super, &me->super);
            return Q_TRAN(&Actor_idle);
        }
        if (me->role == AO_LOGGER) {
            if (LR5_EXPERIMENT == XP_CHUNKS || LR5_EXPERIMENT == XP_LONG_RTC) {
                spin(LR5_EXPERIMENT == XP_LONG_RTC ? 40000 : 500);
                if (bsp_now() < me->end) {
                    QACTIVE_POST(&me->super, &step, &me->super);
                    return Q_HANDLED();
                }
                bsp_probe(2, false);
                app_post(AO_Controller, CAPTURE_DONE_SIG, bsp_now(), 0, 0);
                return Q_TRAN(&Actor_idle);
            }
            ask(me, 5);
            return Q_HANDLED();
        }
        if (me->role == AO_CONTROLLER) {
            if (me->op == 30) {
                bsp_xp_burst(LR5_EXPERIMENT);
                me->op = 3;
                QTimeEvt_armX(&me->timer, app_ms(100), 0);
                return Q_HANDLED();
            }
            if (me->op == 31) {
                DataEvt *a = Q_NEW(DataEvt, BENCH_SIG);
                (void)a;
                DataEvt *b = Q_NEW(DataEvt, BENCH_SIG);
                (void)b;
                Q_ERROR();
            }
            if (me->op == 3) {
                bsp_xp_counts(&me->client, &me->stage);
                QACTIVE_POST(AO_Logger, &query, &me->super);
                return Q_HANDLED();
            }
            if (me->op == 4) {
                spin(LR5_EXPERIMENT == XP_CONTROLLER_RTC ? 30000 : 500);
                if (bsp_now() < me->end) {
                    QACTIVE_POST(&me->super, &step, &me->super);
                    return Q_HANDLED();
                }
                bsp_probe(2, false);
                app_line("DIAG_DONE");
                return Q_TRAN(&Actor_idle);
            }
            if (LR5_EXPERIMENT == XP_CHUNKS || LR5_EXPERIMENT == XP_LONG_RTC) {
                me->cancel_at = bsp_now();
                app_post(AO_Logger, CANCEL_SIG, me->cancel_at, 0, 0);
                return Q_HANDLED();
            }
            app_post(AO_Console, RESET_SIG, bsp_now(), 0, 0);
            app_post(AO_Logger, ALARM_SIG, bsp_now(), 0, 0);
            return Q_HANDLED();
        }
        return Q_HANDLED();
    case CANCEL_SIG:
        if (me->role == AO_LOGGER) {
            bsp_probe(2, false);
            say("CANCEL_LATENCY", bsp_now() - Q_EVT_CAST(DataEvt)->at, 0, 0);
            app_post(AO_Controller, CAPTURE_DONE_SIG, bsp_now(), 0, 0);
            return Q_TRAN(&Actor_idle);
        }
        return Q_HANDLED();
    case CAPTURE_DONE_SIG:
        if (me->role == AO_CONTROLLER) {
            if (me->op == 3) {
                overflow_line(me, Q_EVT_CAST(DataEvt));
            } else
                say("STOP_LATENCY", me->cancel_at ? Q_EVT_CAST(DataEvt)->at - me->cancel_at : 0, 0,
                    0);
            app_line("DIAG_DONE");
            return Q_TRAN(&Actor_idle);
        }
        return Q_HANDLED();
    default:
        return Q_SUPER(&Actor_ready);
    }
}
static QF_MPOOL_EL(DataEvt) small_pool[
#if LR5_EXPERIMENT == 11 || LR5_EXPERIMENT == 12
    1
#else
    16
#endif
];
static QF_MPOOL_EL(LineEvt) line_pool[2];
static QF_MPOOL_EL(TextEvt) text_pool[
#if LR5_EXPERIMENT == 14
    5
#else
    8
#endif
];
static QF_MPOOL_EL(SaveEvt) large_pool[1];
static QSubscrList subs[MAX_PUB_SIG];
static QEvtPtr q1[4], q2[12], q3[24], q4[12], q5[12];
static StackType_t st1[192], st2[160], st4[160], st5[192];
#if LR5_EXPERIMENT == 14
static StackType_t backing[256 + 64];
#define ST3 (backing + 256)
#define ST3_WORDS 64
#else
static StackType_t st3[192];
#define ST3 st3
#define ST3_WORDS 160
#endif
void App_start(void) {
    QF_init();
    QF_poolInit(small_pool, sizeof(small_pool), sizeof(small_pool[0]));
    QF_poolInit(line_pool, sizeof(line_pool), sizeof(line_pool[0]));
    QF_poolInit(text_pool, sizeof(text_pool), sizeof(text_pool[0]));
    QF_poolInit(large_pool, sizeof(large_pool), sizeof(large_pool[0]));
    QActive_psInit(subs, Q_DIM(subs));
    bsp_xp_init();
    Console_ctor();
    ctor(&logger, 1);
    ctor(&sensor, 3);
    ctor(&controller, 4);
    ctor(&bus, 5);
#define START(a, p, q, s, w, n)                                                                    \
    do {                                                                                           \
        QActive_setAttr((a), TASK_NAME_ATTR, (n));                                                 \
        QActive_start((a), (p) == 5 ? QF_prioSpec(5, 4) : (p), (q), Q_DIM(q), (s),                 \
                      (w) * sizeof(StackType_t), NULL);                                            \
        bsp_register((a), (w), Q_DIM(q));                                                          \
    } while (0)
    START(AO_Logger, 1, q1, st1, Q_DIM(st1), "Logger");
    START(AO_Console, 2, q2, st2, Q_DIM(st2), "Console");
    START(AO_Sensor, 3, q3, ST3, ST3_WORDS, "Sensor");
    START(AO_Controller, 4, q4, st4, Q_DIM(st4), "Controller");
    START(AO_Bus, 5, q5, st5, Q_DIM(st5), "Bus");
}
#ifndef LR5_HOST
int main(void) {
    bsp_init();
    App_start();
    return QF_run();
}
#endif
