#include "recorder.h"
#include "ntc.h"
#include "w25q64.h"
#include <string.h>

enum { NTC_PERIOD_US = 1000000, DEBOUNCE_MS = 30, SCENARIO_SECONDS = 60 };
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
    text_append(&app->line, "\r\n");
    const uint64_t start = clock_us(app);
    app->io->base->serial_write(context(app), app->line.bytes);
    if (!app->reporting) {
        perf_add(&app->stats[TASK_UART], elapsed(start, app));
    }
}

static void event_line(Recorder *app, const Event *event, const char *prefix)
{
    text_start(&app->line, prefix);
    text_key(&app->line, " seq=", event->sequence);
    text_key(&app->line, " t_ms=", event->time_ms);
    text_append(&app->line, " type=");
    text_append(&app->line, event_name(event->kind));
    text_append(&app->line, " value=");
    text_i32(&app->line, event->value);
    text_append(&app->line, " crc=OK");
    send(app);
}

static void add_event(Recorder *app, EventKind kind, int32_t value)
{
    const Event event = journal_append(&app->journal, (clock_us(app) - app->started_us) / 1000U, kind, value);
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
    text_start(&app->line, "STATUS");
    text_key(&app->line, " t_us=", clock_us(app));
    text_append(&app->line, " mpu=");
    text_append(&app->line, io_status_name(app->mpu_status));
    text_key(&app->line, " norm_mg=", app->acceleration.norm_mg);
    text_append(&app->line, " ntc=");
    text_append(&app->line, io_status_name(app->ntc_status));
    text_append(&app->line, " temp_c10=");
    text_i32(&app->line, app->temperature);
    text_append(&app->line, app->lid.stable_open ? " lid=OPEN" : " lid=CLOSED");
    text_key(&app->line, " records=", app->journal.count);
    text_key(&app->line, " seq=", app->journal.sequence);
    send(app);
}

static void poll_imu(Recorder *app)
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

static void poll_temperature(Recorder *app)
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

static void poll_lid(Recorder *app)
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

static void probe_event(Recorder *app)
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
    text_start(&app->line, "EVT");
    text_key(&app->line, " t_us=", start);
    text_key(&app->line, " event_us=", occurred);
    text_key(&app->line, " latency_us=", latency);
    text_append(&app->line, " name=probe_reaction source=PA9");
    send(app);
    perf_add(&app->stats[TASK_EVENT], elapsed(start, app));
}

static void stat_line(Recorder *app, const char *name, const PerfStat *stat)
{
    text_start(&app->line, "STAT name=");
    text_append(&app->line, name);
    text_key(&app->line, " n=", stat->count);
    text_key(&app->line, " min_us=", stat->count ? stat->min : 0);
    text_key(&app->line, " avg_us=", stat->count ? stat->sum / stat->count : 0);
    text_key(&app->line, " max_us=", stat->max);
    send(app);
}

static void jitter_line(Recorder *app, const char *name, const Jitter *jitter)
{
    text_start(&app->line, "JITTER name=");
    text_append(&app->line, name);
    text_key(&app->line, " n=", jitter->count);
    text_append(&app->line, " min_us=");
    text_i32(&app->line, jitter->min);
    text_append(&app->line, " max_us=");
    text_i32(&app->line, jitter->max);
    text_key(&app->line, " avg_abs_us=", jitter->count ? jitter->absolute_sum / jitter->count : 0);
    text_key(&app->line, " missed=", jitter->missed);
    send(app);
    text_start(&app->line, "HIST name=");
    text_append(&app->line, name);
    for (unsigned i = 0; i < 6; ++i) {
        text_key(&app->line, " ", jitter->bins[i]);
    }
    send(app);
}

void recorder_report(Recorder *app)
{
    const uint64_t window = clock_us(app) - app->phase_start;
    /* UART is nested in these tasks. Count every occupied interval once. */
    const uint64_t busy_us = app->stats[TASK_IMU].sum + app->stats[TASK_NTC].sum +
        app->stats[TASK_LID].sum + app->stats[TASK_COMMAND].sum +
        app->stats[TASK_STORAGE].sum + app->stats[TASK_EVENT].sum;
    app->reporting = true;
    text_start(&app->line, "REPORT build=");
    text_append(&app->line, app->io->build_id);
    text_key(&app->line, " scenario=S", app->scenario);
    text_key(&app->line, " window_us=", window);
    text_key(&app->line, " imu_period_us=", app->imu_period_us);
    send(app);
    for (unsigned i = 0; i < TASK_COUNT; ++i) {
        stat_line(app, task_names[i], &app->stats[i]);
    }
    stat_line(app, "probe_latency", &app->reaction);
    stat_line(app, "command_latency", &app->command_latency);
    jitter_line(app, "imu", &app->imu_jitter);
    jitter_line(app, "ntc", &app->ntc_jitter);
    text_start(&app->line, "LOAD");
    text_key(&app->line, " busy_us=", busy_us);
    text_key(&app->line, " window_us=", window);
    text_key(&app->line, " permille=", window ? busy_us * 1000U / window : 0);
    send(app);
    text_start(&app->line, "MEM");
    text_key(&app->line, " stack_used=", app->io->stack_used(context(app)));
    text_key(&app->line, " heap_attempts=", app->io->heap_attempts(context(app)));
    text_append(&app->line, " heap_used=0 stack_reserved=3072");
    text_key(&app->line, " journal_bytes=", sizeof(app->journal));
    text_key(&app->line, " snapshot_bytes=", sizeof(app->snapshot));
    send(app);
    text_start(&app->line, "COUNTS");
    text_key(&app->line, " commands=", app->command_count);
    text_key(&app->line, " rx_dropped=", app->io->rx_dropped(context(app)) - app->rx_drop_start);
    text_key(&app->line, " rx_ore=", app->io->rx_overruns(context(app)) - app->rx_ore_start);
    text_key(&app->line, " probes=", app->probe_count);
    text_key(&app->line, " event_dropped=", app->io->event_dropped(context(app)) - app->event_drop_start);
    text_key(&app->line, " sensor_errors=", app->sensor_failures);
    text_key(&app->line, " oversized_commands=", app->command_too_long);
    text_key(&app->line, " saves=", app->snapshot.generation - app->generation_start);
    send(app);
    text_start(&app->line, "STARTUP");
    text_key(&app->line, " first_imu_us=", app->first_imu_us);
    text_key(&app->line, " first_ntc_us=", app->first_ntc_us);
    send(app);
    text_start(&app->line, "END_REPORT");
    send(app);
    app->reporting = false;
}

void recorder_scenario(Recorder *app, unsigned scenario, uint32_t seconds)
{
    app->scenario = (uint8_t)scenario;
    text_start(&app->line, "RUN");
    text_key(&app->line, " scenario=S", scenario);
    text_key(&app->line, " seconds=", seconds);
    text_key(&app->line, " t_us=", clock_us(app));
    text_append(&app->line, " domain=");
    text_append(&app->line, app->io->domain);
    send(app);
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
    if (!strcmp(command, "status")) {
        status_line(app);
    } else if (!strcmp(command, "log")) {
        text_start(&app->line, "LOG_BEGIN");
        text_key(&app->line, " count=", app->journal.count);
        send(app);
        for (unsigned i = 0; i < app->journal.count; ++i) {
            Event event;
            if (journal_get(&app->journal, i, &event)) {
                event_line(app, &event, "RECORD");
            }
        }
        text_start(&app->line, "LOG_END");
        send(app);
    } else if (!strcmp(command, "stats")) {
        recorder_report(app);
    } else if (!strcmp(command, "save")) {
        app->save_requested = true;
    } else if (!strcmp(command, "verify")) {
        app->flash_status = snapshot_scan(&app->snapshot, &app->io->base->spi);
        text_start(&app->line, "SAVED status=");
        text_append(&app->line, io_status_name(app->flash_status));
        text_key(&app->line, " generation=", app->snapshot.generation);
        text_key(&app->line, " records=", app->snapshot.last_count);
        send(app);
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
            app->imu_period_us = ms * 1000U;
            app->next_imu = clock_us(app);
            app->imu_jitter = (Jitter){0};
        }
    } else if (!strcmp(command, "fault nack") || !strcmp(command, "fault timeout")) {
        app->injected_fault = !strcmp(command + 6, "nack") ? IO_NACK : IO_TIMEOUT;
        app->fault_until_ms = (uint32_t)(clock_us(app) / 1000U) + 3000U;
        text_start(&app->line, "INJECTION duration_ms=3000 status=");
        text_append(&app->line, io_status_name(app->injected_fault));
        send(app);
    } else {
        text_start(&app->line, "HELP status | log | stats | save | verify | s1 | s2 | s3 | suite | auto off | period 20 | fault nack | fault timeout | soak");
        send(app);
    }
}

/* Editing and echo belong only to the human USART2 console (source 0).
 * The external USART1 stimulus keeps the measured rev5 line semantics. */
static void console_echo(Recorder *app, const char *text)
{
    const uint64_t start = clock_us(app);
    app->io->base->serial_write(context(app), text);
    if (!app->reporting) {
        perf_add(&app->stats[TASK_UART], elapsed(start, app));
    }
}

void recorder_console_ready(Recorder *app)
{
    console_echo(app, "\r\nCONSOLE_READY input_echo=ON backspace=ON\r\nType status and press Enter.\r\n> ");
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

static void poll_commands(Recorder *app)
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
                    text_start(&app->line, "CMD received=\"");
                    text_append(&app->line, app->commands[0]);
                    text_append(&app->line, "\"");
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

bool recorder_fixture_selftest(Recorder *app)
{
    /* Exercise actual external EVENT/UART with one real flash save before S1. */
    app->automatic = false;
    app->phase_end = UINT64_MAX;
    text_start(&app->line, "FIXTURE_SELFTEST_BEGIN");
    send(app);
    app->io->probe(context(app), PROBE_STRESS, true);
    app->save_requested = true;
    const uint64_t started = clock_us(app);
    while (clock_us(app) - started < 1000000U) {
        recorder_step(app);
        app->io->base->delay_ms(context(app), 1);
    }
    app->io->probe(context(app), PROBE_STRESS, false);
    const bool passed = app->probe_count > 0 && app->external_command_count > 0;
    text_start(&app->line, "FIXTURE_SELFTEST");
    text_key(&app->line, " events_seen=", app->probe_count);
    text_key(&app->line, " commands_seen=", app->external_command_count);
    text_append(&app->line, passed ? " result=PASS" : " result=FAIL");
    send(app);
    if (!passed) {
        text_start(&app->line, "AUTO_PAUSED fixture_check=FAIL save_vcd=lr3-rev5-metrics.vcd");
        send(app);
    }
    RxByte unused;
    uint64_t unused_time;
    while (app->io->receive(context(app), &unused)) { }
    while (app->io->take_probe_event(context(app), &unused_time)) { }
    memset(app->command_used, 0, sizeof(app->command_used));
    memset(app->command_discard, 0, sizeof(app->command_discard));
    recorder_scenario(app, 1, passed ? SCENARIO_SECONDS : 0);
    app->automatic = passed;
    return passed;
}

static void save_journal(Recorder *app)
{
    const uint64_t start = clock_us(app);
    app->io->probe(context(app), PROBE_LONG, true);
    app->flash_status = snapshot_save(&app->snapshot, &app->io->base->spi, &app->journal);
    app->io->probe(context(app), PROBE_LONG, false);
    const uint32_t duration = elapsed(start, app);
    perf_add(&app->stats[TASK_STORAGE], duration);
    text_start(&app->line, "SAVE");
    text_key(&app->line, " t_us=", start);
    text_key(&app->line, " duration_us=", duration);
    text_append(&app->line, " status=");
    text_append(&app->line, io_status_name(app->flash_status));
    text_key(&app->line, " generation=", app->snapshot.generation);
    send(app);
    if (app->scenario == 3 && app->saves == 3) {
        text_start(&app->line, "FIXTURE_CHECK");
        text_key(&app->line, " events_seen=", app->probe_count);
        text_key(&app->line, " commands_seen=", app->external_command_count);
        text_append(&app->line, app->probe_count && app->external_command_count ?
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
    text_start(&app->line, "BOOT lab=3 build=");
    text_append(&app->line, io->build_id);
    text_append(&app->line, " clock=SysTick64 units=us domain=");
    text_append(&app->line, io->domain);
    text_append(&app->line, " console=115200 auto=fixture-check fixture=source-v5");
    send(app);
    app->mpu_status = initialize_mpu(app);
    app->mpu_ready = app->mpu_status == IO_OK;
    io->base->delay_ms(context(app), 50);
    app->next_imu = app->next_ntc = clock_us(app);
    poll_imu(app);
    poll_temperature(app);
    FlashCheck check;
    app->flash_status = w25q64_selftest(&io->base->spi, &check);
    if (app->flash_status == IO_OK) {
        app->flash_status = snapshot_scan(&app->snapshot, &io->base->spi);
    }
    text_start(&app->line, "SELFTEST mpu=");
    text_append(&app->line, io_status_name(app->mpu_status));
    text_append(&app->line, " ntc=");
    text_append(&app->line, io_status_name(app->ntc_status));
    text_append(&app->line, app->lid.stable_open ? " lid=OPEN flash=" : " lid=CLOSED flash=");
    text_append(&app->line, io_status_name(app->flash_status));
    text_append(&app->line, " mpu_range_g=4");
    send(app);
    recorder_scenario(app, 1, SCENARIO_SECONDS);
}

void recorder_step(Recorder *app)
{
    const uint64_t start = clock_us(app);
    if (start >= app->phase_end) {
        recorder_report(app);
        if (app->automatic && app->scenario < 3) {
            recorder_scenario(app, app->scenario + 1U, SCENARIO_SECONDS);
        } else {
            app->automatic = false;
            app->phase_end = UINT64_MAX;
            recorder_scenario(app, 1, 0);
            text_start(&app->line, "DONE suite_finished=1 monitoring=S1 auto_reports_saved_in_uart=1");
            send(app);
        }
        return;
    }
    app->io->probe(context(app), PROBE_LOOP, true);
    if (app->previous_loop) {
        perf_add(&app->stats[TASK_PERIOD], (uint32_t)(start - app->previous_loop));
    }
    app->previous_loop = start;
    ++app->loops;
    probe_event(app);
    poll_lid(app);
    poll_imu(app);
    poll_temperature(app);
    poll_commands(app);
    const uint64_t now = clock_us(app);
    uint32_t skipped;
    if (app->scenario >= 2 && period_due(now, &app->next_status, 1000000U, &skipped)) {
        const uint64_t tx_start = clock_us(app);
        status_line(app);
        perf_add(&app->stats[TASK_COMMAND], elapsed(tx_start, app));
    }
    const uint32_t save_period = app->scenario == 3 ? 1500000U : 10000000U;
    if (app->save_requested || (app->scenario >= 2 && (app->scenario == 2 || app->saves < 35) &&
                              period_due(now, &app->next_save, save_period, &skipped))) {
        app->save_requested = false;
        ++app->saves;
        save_journal(app);
    }
    app->io->probe(context(app), PROBE_LOOP, false);
    const uint32_t duration = elapsed(start, app);
    perf_add(&app->stats[TASK_LOOP], duration);
}
