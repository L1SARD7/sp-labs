#ifndef TRANSPORT_RECORDER_H
#define TRANSPORT_RECORDER_H
#include "recorder_io.h"
#include "journal.h"
#include "lid.h"
#include "mpu6050.h"
#include "performance.h"
#include "snapshot.h"
#include "text.h"

typedef enum { TASK_IMU, TASK_NTC, TASK_LID, TASK_COMMAND, TASK_STORAGE, TASK_EVENT, TASK_UART, TASK_LOOP, TASK_PERIOD, TASK_COUNT } TaskId;
typedef struct Recorder {
    const RecorderIo *io;
    Journal journal;
    Snapshot snapshot;
    PerfStat stats[TASK_COUNT];
    PerfStat reaction, command_latency;
    Jitter imu_jitter, ntc_jitter;
    LidState lid;
    MpuAccel acceleration;
    uint64_t started_us, phase_start, previous_loop;
    uint64_t next_imu, next_ntc, next_status, next_save, phase_end;
    uint64_t first_imu_us, first_ntc_us;
    uint32_t imu_period_us, generation_start, rx_drop_start, rx_ore_start, event_drop_start;
    uint32_t probe_count, command_count, external_command_count, command_too_long, sensor_failures, loops;
    uint32_t fault_until_ms;
    char commands[2][48];
    uint32_t command_start[2];
    uint8_t command_used[2];
    bool command_discard[2];
    uint8_t console_escape;
    bool console_cr, console_non_ascii;
    int16_t temperature;
    int8_t temperature_band;
    uint8_t temperature_count;
    uint8_t scenario;
    uint8_t failures;
    uint8_t saves;
    bool impact_armed, temperature_reported, mpu_ready, automatic, reporting, save_requested, verify_requested;
    IoStatus mpu_status, ntc_status, flash_status, injected_fault;
} Recorder;

void recorder_init(Recorder *app, const RecorderIo *io);
void recorder_report(Recorder *app);
void recorder_scenario(Recorder *app, unsigned scenario, uint32_t seconds);
void recorder_command(Recorder *app, const char *command);
void recorder_console_ready(Recorder *app);
void recorder_poll_imu(Recorder *app);
void recorder_poll_ntc(Recorder *app);
void recorder_poll_lid(Recorder *app);
void recorder_poll_probe(Recorder *app);
void recorder_poll_commands(Recorder *app);
void recorder_save(Recorder *app);
void recorder_verify(Recorder *app);
void recorder_monitor(Recorder *app);
#endif
