#include "recorder.h"
#include "rtos_app.h"
#include "ntc.h"
#include "w25q64.h"
#include <string.h>

#ifndef LR4_SCENARIO_SECONDS
#define LR4_SCENARIO_SECONDS 60
#endif
enum { NTC_PERIOD_US = 1000000, DEBOUNCE_MS = 30, SCENARIO_SECONDS = LR4_SCENARIO_SECONDS };
static const char *const task_names[] = {"imu", "ntc", "lid", "command", "storage", "event", "uart_tx", "loop_work", "loop_period"};

static void *context(const Recorder *app)
{
    return app->io->base->context;
}

static uint64_t clock_us(const Recorder *app)
{
    return app->io->now_us(context(app));
}

static uint32_t elapsed(uint64_t started, const Recorder *app)
{
    return (uint32_t)(clock_us(app) - started);
}

static void send(Recorder *app)
{
    text_append(rtos_text(), "\r\n");
    const uint64_t start = clock_us(app);
    app->io->base->serial_write(context(app), rtos_text()->bytes);
    (void)start;
}

static void event_line(Recorder *app, const Event *event, const char *prefix)
{
    text_start(rtos_text(), prefix);
    text_key(rtos_text(), " seq=", event->sequence);
    text_key(rtos_text(), " t_ms=", event->time_ms);
    text_append(rtos_text(), " type=");
    text_append(rtos_text(), event_name(event->kind));
    text_append(rtos_text(), " value=");
    text_i32(rtos_text(), event->value);
    text_append(rtos_text(), " crc=OK");
    send(app);
}

static void add_event(Recorder *app, EventKind kind, int32_t value)
{
    const uint32_t mask = rtos_lock();
    const Event event = journal_append(&app->journal, (clock_us(app) - app->started_us) / 1000U, kind, value);
    rtos_unlock(mask);
    event_line(app, &event, "EVENT");
}

static IoStatus initialize_mpu(Recorder *app)
{
    uint8_t id;
    const LabIo *io = app->io->base;
    IoStatus status = io->start_gpio_i2c(context(app));
    if (status == IO_OK) {
        status = mpu6050_init(&io->i2c, &id);
    }
    if (status == IO_OK) {
        status = io->i2c.write(io->i2c.context, MPU6050_ADDRESS, 0x1C, 0x08);
    }
    return status;
}

static void status_line(Recorder *app)
{
    const uint32_t mask=rtos_lock();
    const uint64_t at=clock_us(app);
    const IoStatus mpu=app->mpu_status,ntc=app->ntc_status;
    const uint32_t norm=app->acceleration.norm_mg,count=app->journal.count,sequence=app->journal.sequence;
    const int16_t temperature=app->temperature;
    const bool open=app->lid.stable_open;
    rtos_unlock(mask);
    text_start(rtos_text(), "STATUS");
    text_key(rtos_text(), " t_us=", at);
    text_append(rtos_text(), " mpu=");
    text_append(rtos_text(), io_status_name(mpu));
    text_key(rtos_text(), " norm_mg=", norm);
    text_append(rtos_text(), " ntc=");
    text_append(rtos_text(), io_status_name(ntc));
    text_append(rtos_text(), " temp_c10=");
    text_i32(rtos_text(), temperature);
    text_append(rtos_text(), open ? " lid=OPEN" : " lid=CLOSED");
    text_key(rtos_text(), " records=", count);
    text_key(rtos_text(), " seq=", sequence);
    send(app);
}

void recorder_poll_imu(Recorder *app)
{
    const uint64_t start = clock_us(app);
    uint32_t skipped;
    if (!period_due(start, &app->next_imu, app->imu_period_us, &skipped)) {
        return;
    }
    jitter_add(&app->imu_jitter, start, app->imu_period_us, skipped);
    app->io->probe(context(app), PROBE_IMU, true);
    if (app->injected_fault != IO_OK &&
        (int32_t)((uint32_t)(start / 1000U) - app->fault_until_ms) < 0) {
        app->mpu_status = app->injected_fault;
        if (app->injected_fault == IO_TIMEOUT) {
            app->io->base->delay_ms(context(app), 15);
        }
    } else {
        app->injected_fault = IO_OK;
        app->mpu_status = app->mpu_ready ? IO_OK : initialize_mpu(app);
        if (app->mpu_status == IO_OK) {
            app->mpu_status = mpu6050_accel_4g(&app->io->base->i2c, &app->acceleration);
        }
    }
    app->io->probe(context(app), PROBE_IMU, false);
    if (app->mpu_status != IO_OK) {
        ++app->sensor_failures;
        if (app->failures < 3) {
            ++app->failures;
            if (app->failures == 3) {
                app->mpu_ready = false;
                add_event(app, EVENT_SENSOR_FAULT, app->mpu_status);
            }
        }
    } else {
        if (!app->first_imu_us) {
            app->first_imu_us = clock_us(app);
        }
        if (app->failures >= 3) {
            add_event(app, EVENT_SENSOR_RECOVERED, 0);
        }
        app->failures = 0;
        app->mpu_ready = true;
        if (app->acceleration.norm_mg < 1800) {
            app->impact_armed = true;
        }
        if (app->impact_armed && app->acceleration.norm_mg >= 2000) {
            app->impact_armed = false;
            add_event(app, EVENT_IMPACT, (int32_t)app->acceleration.norm_mg);
        }
    }
    perf_add(&app->stats[TASK_IMU], elapsed(start, app));
}

void recorder_poll_ntc(Recorder *app)
{
    const uint64_t start = clock_us(app);
    uint32_t skipped;
    if (!period_due(start, &app->next_ntc, NTC_PERIOD_US, &skipped)) {
        return;
    }
    jitter_add(&app->ntc_jitter, start, NTC_PERIOD_US, skipped);
    uint16_t raw;
    app->ntc_status = app->io->base->read_adc(context(app), &raw);
    if (app->ntc_status == IO_OK) {
        app->ntc_status = ntc_convert(raw, &app->temperature);
    }
    if (app->ntc_status != IO_OK) {
        app->temperature_count = 0;
        app->temperature_band = 0;
        app->temperature_reported = false;
    } else {
        if (!app->first_ntc_us) {
            app->first_ntc_us = clock_us(app);
        }
        const int8_t band = app->temperature < 50 ? -1 : app->temperature > 300 ? 1 : 0;
        if (band != app->temperature_band) {
            app->temperature_count = 0;
            app->temperature_reported = false;
            app->temperature_band = band;
        }
        if (band && app->temperature_count < 3) {
            ++app->temperature_count;
        }
        if (band && app->temperature_count == 3 && !app->temperature_reported) {
            app->temperature_reported = true;
            add_event(app, EVENT_TEMPERATURE, app->temperature);
        }
    }
    perf_add(&app->stats[TASK_NTC], elapsed(start, app));
}

void recorder_poll_lid(Recorder *app)
{
    const uint64_t start = clock_us(app);
    const LabIo *io = app->io->base;
    if (lid_update(&app->lid, io->lid_is_open(context(app)), (uint32_t)(start / 1000U))) {
        io->set_lid_led(context(app), app->lid.stable_open);
        if (app->lid.stable_open) {
            add_event(app, EVENT_LID, 1);
        }
    }
    perf_add(&app->stats[TASK_LID], elapsed(start, app));
}

void recorder_poll_probe(Recorder *app)
{
    uint64_t occurred;
    if (!app->io->take_probe_event(context(app), &occurred)) {
        return;
    }
    const uint64_t start = clock_us(app);
    app->io->probe(context(app), PROBE_REACT, true);
    const uint32_t latency = (uint32_t)(start - occurred);
    perf_add(&app->reaction, latency);
    ++app->probe_count;
    app->io->probe(context(app), PROBE_REACT, false);
    text_start(rtos_text(), "EVT");
    text_key(rtos_text(), " t_us=", start);
    text_key(rtos_text(), " event_us=", occurred);
    text_key(rtos_text(), " latency_us=", latency);
    text_append(rtos_text(), " name=probe_reaction source=PA9");
    send(app);
    perf_add(&app->stats[TASK_EVENT], elapsed(start, app));
}

static void stat_line(Recorder *app, const char *name, const PerfStat *stat)
{
    text_start(rtos_text(), "STAT name=");
    text_append(rtos_text(), name);
    text_key(rtos_text(), " n=", stat->count);
    text_key(rtos_text(), " min_us=", stat->count ? stat->min : 0);
    text_key(rtos_text(), " avg_us=", stat->count ? stat->sum / stat->count : 0);
    text_key(rtos_text(), " max_us=", stat->max);
    send(app);
}

static void jitter_line(Recorder *app, const char *name, const Jitter *jitter)
{
    text_start(rtos_text(), "JITTER name=");
    text_append(rtos_text(), name);
    text_key(rtos_text(), " n=", jitter->count);
    text_append(rtos_text(), " min_us=");
    text_i32(rtos_text(), jitter->min);
    text_append(rtos_text(), " max_us=");
    text_i32(rtos_text(), jitter->max);
    text_key(rtos_text(), " avg_abs_us=", jitter->count ? jitter->absolute_sum / jitter->count : 0);
    text_key(rtos_text(), " missed=", jitter->missed);
    send(app);
    text_start(rtos_text(), "HIST name=");
    text_append(rtos_text(), name);
    for (unsigned i = 0; i < 6; ++i) {
        text_key(rtos_text(), " ", jitter->bins[i]);
    }
    send(app);
}

typedef struct {
    PerfStat stats[TASK_COUNT], reaction, command_latency;
    Jitter imu_jitter, ntc_jitter;
    uint64_t window, busy, first_imu_us, first_ntc_us;
    uint32_t scenario, imu_period_us, stack, heap, commands, drops, ores, probes,
             event_drops, errors, oversized, saves;
} ReportView;
static union { ReportView report; Journal journal; Text boot; } command_scratch;
Text *recorder_boot_text(void) { return &command_scratch.boot; }

void recorder_report(Recorder *app)
{
    ReportView *view = &command_scratch.report;
    const uint32_t mask = rtos_lock();
    *view = (ReportView){
        .window=clock_us(app)-app->phase_start, .scenario=app->scenario,
        .imu_period_us=app->imu_period_us, .reaction=app->reaction,
        .command_latency=app->command_latency, .imu_jitter=app->imu_jitter,
        .ntc_jitter=app->ntc_jitter, .first_imu_us=app->first_imu_us,
        .first_ntc_us=app->first_ntc_us, .commands=app->command_count,
        .drops=app->io->rx_dropped(context(app))-app->rx_drop_start,
        .ores=app->io->rx_overruns(context(app))-app->rx_ore_start,
        .probes=app->probe_count,
        .event_drops=app->io->event_dropped(context(app))-app->event_drop_start,
        .errors=app->sensor_failures, .oversized=app->command_too_long,
        .saves=app->snapshot.generation-app->generation_start
    };
    memcpy(view->stats,app->stats,sizeof(view->stats));
    view->busy=rtos_busy_us(view->window);
    rtos_unlock(mask);
    view->stack=app->io->stack_used(context(app));
    view->heap=app->io->heap_attempts(context(app));
    app->reporting = true;
    text_start(rtos_text(), "REPORT build=");
    text_append(rtos_text(), app->io->build_id);
    text_key(rtos_text(), " scenario=S", view->scenario);
    text_key(rtos_text(), " window_us=", view->window);
    text_key(rtos_text(), " imu_period_us=", view->imu_period_us);
    send(app);
    for (unsigned i = 0; i < TASK_COUNT; ++i) {
        stat_line(app, task_names[i], &view->stats[i]);
    }
    stat_line(app, "probe_latency", &view->reaction);
    stat_line(app, "command_latency", &view->command_latency);
    jitter_line(app, "imu", &view->imu_jitter);
    jitter_line(app, "ntc", &view->ntc_jitter);
    text_start(rtos_text(), "LOAD");
    text_key(rtos_text(), " busy_us=", view->busy);
    text_key(rtos_text(), " window_us=", view->window);
    text_key(rtos_text(), " permille=", view->window ? view->busy * 1000U / view->window : 0);
    send(app);
    text_start(rtos_text(), "MEM");
    text_key(rtos_text(), " stack_used=", view->stack);
    text_key(rtos_text(), " heap_attempts=", view->heap);
    rtos_memory(rtos_text());
    text_key(rtos_text(), " journal_bytes=", sizeof(app->journal));
    text_key(rtos_text(), " snapshot_bytes=", sizeof(app->snapshot));
    send(app);
    text_start(rtos_text(), "COUNTS");
    text_key(rtos_text(), " commands=", view->commands);
    text_key(rtos_text(), " rx_dropped=", view->drops);
    text_key(rtos_text(), " rx_ore=", view->ores);
    text_key(rtos_text(), " probes=", view->probes);
    text_key(rtos_text(), " event_dropped=", view->event_drops);
    text_key(rtos_text(), " sensor_errors=", view->errors);
    text_key(rtos_text(), " oversized_commands=", view->oversized);
    text_key(rtos_text(), " saves=", view->saves);
    send(app);
    text_start(rtos_text(), "STARTUP");
    text_key(rtos_text(), " first_imu_us=", view->first_imu_us);
    text_key(rtos_text(), " first_ntc_us=", view->first_ntc_us);
    send(app);
    text_start(rtos_text(), "END_REPORT");
    send(app);
    app->reporting = false;
}

void recorder_scenario(Recorder *app, unsigned scenario, uint32_t seconds)
{
    /* Finish an old Flash request before resetting a measurement window. */
    if(rtos_running()) { app->phase_end=0; rtos_wait_storage_idle(); }
    text_start(rtos_text(), "RUN");
    text_key(rtos_text(), " scenario=S", scenario);
    text_key(rtos_text(), " seconds=", seconds);
    text_key(rtos_text(), " t_us=", clock_us(app));
    text_append(rtos_text(), " domain=");
    text_append(rtos_text(), app->io->domain);
    send(app);
    rtos_uart_drain();
    const uint32_t mask = rtos_lock();
    app->scenario = (uint8_t)scenario;
    app->io->probe(context(app), PROBE_STRESS, scenario == 3);
    for (unsigned i = 0; i < TASK_COUNT; ++i) {
        app->stats[i] = (PerfStat){0};
    }
    app->reaction = (PerfStat){0};
    app->command_latency = (PerfStat){0};
    app->imu_jitter = (Jitter){0};
    app->ntc_jitter = (Jitter){0};
    app->phase_start = clock_us(app);
    app->phase_end = seconds ? app->phase_start + (uint64_t)seconds * 1000000U : UINT64_MAX;
    app->previous_loop = 0;
    app->next_imu = app->next_ntc = app->phase_start;
    app->next_status = app->phase_start + 1000000U;
    app->next_save = app->phase_start + (scenario == 3 ? 500000U : 10000000U);
    app->probe_count = app->command_count = app->sensor_failures = app->command_too_long = 0;
    app->external_command_count = 0;
    app->generation_start = app->snapshot.generation;
    app->rx_drop_start = app->io->rx_dropped(context(app));
    app->rx_ore_start = app->io->rx_overruns(context(app));
    app->event_drop_start = app->io->event_dropped(context(app));
    app->saves = 0;
    rtos_unlock(mask);
    rtos_phase_begin();
}

static unsigned decimal(const char *text)
{
    unsigned value = 0;
    if (!*text) {
        return 0;
    }
    while (*text >= '0' && *text <= '9' && value <= 100000U) {
        value = value * 10U + (unsigned)(*text++ - '0');
    }
    return *text ? 0 : value;
}

void recorder_command(Recorder *app, const char *command)
{
    if (rtos_command(command)) {
        return;
    } else if (!strcmp(command, "status")) {
        status_line(app);
    } else if (!strcmp(command, "log")) {
        const uint32_t mask = rtos_lock();
        command_scratch.journal = app->journal;
        rtos_unlock(mask);
        text_start(rtos_text(), "LOG_BEGIN");
        text_key(rtos_text(), " count=", command_scratch.journal.count);
        send(app);
        for (unsigned i = 0; i < command_scratch.journal.count; ++i) {
            Event event;
            if (journal_get(&command_scratch.journal, i, &event)) {
                event_line(app, &event, "RECORD");
            }
        }
        text_start(rtos_text(), "LOG_END");
        send(app);
    } else if (!strcmp(command, "stats")) {
        recorder_report(app);
    } else if (!strcmp(command, "save")) {
        app->save_requested = true;
    } else if (!strcmp(command, "verify")) {
        app->verify_requested = true;
    } else if (!strcmp(command, "auto off")) {
        app->automatic = false;
        app->phase_end = UINT64_MAX;
    } else if (!strcmp(command, "suite")) {
        app->automatic = true;
        recorder_scenario(app, 1, SCENARIO_SECONDS);
    } else if (!strcmp(command, "soak")) {
        app->automatic = false;
        recorder_scenario(app, 2, 3600);
    } else if (!strcmp(command, "s1") || !strcmp(command, "s2") || !strcmp(command, "s3")) {
        app->automatic = false;
        recorder_scenario(app, (unsigned)(command[1] - '0'), SCENARIO_SECONDS);
    } else if (!strncmp(command, "period ", 7)) {
        const unsigned ms = decimal(command + 7);
        if (ms && ms <= 1000) {
            const uint32_t mask = rtos_lock();
            app->imu_period_us = ms * 1000U;
            app->next_imu = clock_us(app);
            app->imu_jitter = (Jitter){0};
            rtos_unlock(mask);
        }
    } else if (!strcmp(command, "fault nack") || !strcmp(command, "fault timeout")) {
        app->injected_fault = !strcmp(command + 6, "nack") ? IO_NACK : IO_TIMEOUT;
        app->fault_until_ms = (uint32_t)(clock_us(app) / 1000U) + 3000U;
        text_start(rtos_text(), "INJECTION duration_ms=3000 status=");
        text_append(rtos_text(), io_status_name(app->injected_fault));
        send(app);
    } else {
        text_start(rtos_text(), "HELP status|log|stats|save|verify|s1|s2|s3|suite|auto off|period 20|fault nack|fault timeout|soak");
        send(app);
    }
}

/* Editing and echo belong only to the human USART2 console (source 0).
 * The external USART1 stimulus keeps the measured rev5 line semantics. */
static void console_echo(Recorder *app, const char *text)
{
    const uint64_t start = clock_us(app);
    app->io->base->serial_write(context(app), text);
    (void)start;
}

void recorder_console_ready(Recorder *app)
{
    console_echo(app, "\r\nCONSOLE_READY input_echo=ON backspace=ON\r\nType status, then Enter.\r\n> ");
}

static bool console_byte(Recorder *app, uint8_t *byte)
{
    const bool paired_lf = app->console_cr && *byte == '\n';
    app->console_cr = *byte == '\r';
    if (paired_lf) { return false; }
    if (app->console_escape) {
        if (app->console_escape == 1 && (*byte == '[' || *byte == 'O')) {
            app->console_escape = 2;
        } else if (app->console_escape == 1 || (*byte >= 0x40 && *byte <= 0x7e)) {
            app->console_escape = 0;
        }
        return false;
    }
    if (*byte == 27) { app->console_escape = 1; return false; }
    if (*byte == 8 || *byte == 127) {
        if (app->command_used[0] && !app->command_discard[0]) {
            --app->command_used[0];
            console_echo(app, "\b \b");
        }
        return false;
    }
    if (*byte == 21 || *byte == 3) {
        app->command_used[0] = 0;
        app->command_discard[0] = false;
        app->console_non_ascii = false;
        console_echo(app, "\r\n> ");
        return false;
    }
    if (*byte >= 128) { app->console_non_ascii = true; return false; }
    if (*byte == '\t') { *byte = ' '; }
    if (*byte >= 32 && *byte <= 126) {
        const char text[] = {(char)*byte, 0};
        console_echo(app, text);
    }
    return true;
}

static void console_normalize(Recorder *app)
{
    char *line = app->commands[0];
    unsigned out = 0;
    for (unsigned i = 0; i < app->command_used[0]; ++i) {
        char c = line[i];
        if (c == ' ' && (!out || line[out - 1] == ' ')) { continue; }
        if (c >= 'A' && c <= 'Z') { c = (char)(c + ('a' - 'A')); }
        line[out++] = c;
    }
    if (out && line[out - 1] == ' ') { --out; }
    line[out] = 0;
    app->command_used[0] = (uint8_t)out;
}

void recorder_poll_commands(Recorder *app)
{
    const uint64_t start = clock_us(app);
    RxByte rx;
    bool worked = false;
    for (unsigned i = 0; i < 64 && app->io->receive(context(app), &rx); ++i) {
        worked = true;
        const unsigned source = rx.source ? 1U : 0U;
        if (source == 0 && !console_byte(app, &rx.byte)) { continue; }
        if (rx.byte == '\r' || rx.byte == '\n') {
            if (source == 0) {
                console_echo(app, "\r\n");
                if (app->console_non_ascii) {
                    console_echo(app, "ERROR: use the English keyboard layout.\r\n");
                    app->command_used[0] = 0;
                    app->command_discard[0] = false;
                } else if (!app->command_discard[0]) {
                    console_normalize(app);
                }
            }
            if (app->command_discard[source]) {
                ++app->command_too_long;
                if (source == 0) {
                    console_echo(app, "ERROR: command too long (maximum 47 characters).\r\n");
                }
            } else if (app->command_used[source]) {
                app->commands[source][app->command_used[source]] = 0;
                ++app->command_count;
                if (source == 1U) { ++app->external_command_count; }
                perf_add(&app->command_latency, (uint32_t)clock_us(app) - app->command_start[source]);
                if (source == 0) {
                    text_start(rtos_text(), "CMD received=\"");
                    text_append(rtos_text(), app->commands[0]);
                    text_append(rtos_text(), "\"");
                    send(app);
                }
                recorder_command(app, app->commands[source]);
            }
            app->command_used[source] = 0;
            app->command_discard[source] = false;
            if (source == 0) {
                app->console_non_ascii = false;
                console_echo(app, "> ");
            }
            break;
        }
        if (!app->command_used[source]) {
            app->command_start[source] = rx.arrived_us;
        }
        if (!app->command_discard[source] && rx.byte >= 32 && rx.byte <= 126) {
            if (app->command_used[source] + 1U == sizeof(app->commands[source])) {
                app->command_discard[source] = true;
            } else {
                app->commands[source][app->command_used[source]++] = (char)rx.byte;
            }
        }
    }
    if (worked) {
        perf_add(&app->stats[TASK_COMMAND], elapsed(start, app));
    }
}


void recorder_save(Recorder *app)
{
    const uint64_t start = clock_us(app);
    app->io->probe(context(app), PROBE_LONG, true);
    snapshot_prepare(&app->snapshot, &app->journal);
    app->flash_status = snapshot_commit(&app->snapshot, &app->io->base->spi);
    app->io->probe(context(app), PROBE_LONG, false);
    const uint32_t duration = elapsed(start, app);
    perf_add(&app->stats[TASK_STORAGE], duration);
    text_start(rtos_text(), "SAVE");
    text_key(rtos_text(), " t_us=", start);
    text_key(rtos_text(), " duration_us=", duration);
    text_append(rtos_text(), " status=");
    text_append(rtos_text(), io_status_name(app->flash_status));
    text_key(rtos_text(), " generation=", app->snapshot.generation);
    send(app);
    if (app->scenario == 3 && app->saves == 3) {
        text_start(rtos_text(), "FIXTURE_CHECK");
        text_key(rtos_text(), " events_seen=", app->probe_count);
        text_key(rtos_text(), " commands_seen=", app->external_command_count);
        text_append(rtos_text(), app->probe_count && app->external_command_count ?
                    " result=INPUT_ACTIVE" : " result=CHECK_EN_EVENT_UART");
        send(app);
    }
}

void recorder_init(Recorder *app, const RecorderIo *io)
{
    *app = (Recorder){.io = io, .imu_period_us = 20000, .automatic = true, .impact_armed = true};
    app->started_us = clock_us(app);
    journal_clear(&app->journal);
    lid_init(&app->lid, io->base->lid_is_open(context(app)), (uint32_t)(clock_us(app) / 1000U));
    io->base->set_lid_led(context(app), app->lid.stable_open);
    text_start(rtos_text(), "BOOT lab=4 build=");
    text_append(rtos_text(), io->build_id);
    text_append(rtos_text(), " clock=SysTick64 units=us domain=");
    text_append(rtos_text(), io->domain);
    text_append(rtos_text(), " console=115200 kernel=FreeRTOS-V11.1.0");
    send(app);
    app->mpu_status = initialize_mpu(app);
    app->mpu_ready = app->mpu_status == IO_OK;
    io->base->delay_ms(context(app), 50);
    app->next_imu = app->next_ntc = clock_us(app);
    recorder_poll_imu(app);
    recorder_poll_ntc(app);
    FlashCheck check;
    app->flash_status = w25q64_selftest(&io->base->spi, &check);
    if (app->flash_status == IO_OK) {
        app->flash_status = snapshot_scan(&app->snapshot, &io->base->spi);
    }
    text_start(rtos_text(), "SELFTEST mpu=");
    text_append(rtos_text(), io_status_name(app->mpu_status));
    text_append(rtos_text(), " ntc=");
    text_append(rtos_text(), io_status_name(app->ntc_status));
    text_append(rtos_text(), app->lid.stable_open ? " lid=OPEN flash=" : " lid=CLOSED flash=");
    text_append(rtos_text(), io_status_name(app->flash_status));
    text_append(rtos_text(), " mpu_range_g=4");
    send(app);
    app->automatic = false;
    recorder_scenario(app, 1, 0);
}


void recorder_verify(Recorder *app)
{
        app->flash_status = snapshot_scan(&app->snapshot, &app->io->base->spi);
        text_start(rtos_text(), "SAVED status=");
        text_append(rtos_text(), io_status_name(app->flash_status));
        text_key(rtos_text(), " generation=", app->snapshot.generation);
        text_key(rtos_text(), " records=", app->snapshot.last_count);
        send(app);
}

/* Executed by the command task; Flash itself belongs only to storage. */
void recorder_monitor(Recorder *app)
{
    const uint64_t now=clock_us(app);
    if (now >= app->phase_end) {
        app->io->probe(context(app), PROBE_STRESS, false);
        recorder_report(app);
        rtos_uart_drain();
        if (app->automatic && app->scenario < 3) {
            recorder_scenario(app, app->scenario+1, SCENARIO_SECONDS);
        } else {
            app->automatic=false;
            recorder_scenario(app,1,0);
            text_start(rtos_text(),"DONE suite_finished=1 monitoring=S1 auto_reports_saved_in_uart=1");
            send(app);
        }
        return;
    }
    uint32_t skipped;
    if (app->scenario>=2 && period_due(now,&app->next_status,1000000,&skipped)) {
        status_line(app);
    }
}
