#ifndef LR5_APP_H
#define LR5_APP_H
#include "journal.h"
#include "performance.h"
#include "qpc.h"
#include "text.h"
#include "transport.h"
#ifdef LR5_HOST
#define APP_DOMAIN "HOST_LOGIC"
#else
#define APP_DOMAIN "Wokwi"
#endif
enum Signals {
    SAMPLE_SIG = Q_USER_SIG,
    ALARM_SIG,
    MAX_PUB_SIG,
    STEP_SIG = MAX_PUB_SIG,
    PERIOD_SIG,
    RETRY_SIG,
    BUS_REQ_SIG,
    BUS_DONE_SIG,
    COMMAND_SIG,
    TEXT_SIG,
    TX_DONE_SIG,
    TX_ACK_SIG,
    PROBE_SIG,
    PHASE_SIG,
    SAVE_SIG,
    VERIFY_SIG,
    SAVE_DONE_SIG,
    FLASH_READY_SIG,
    SENSOR_READY_SIG,
    HOUSE_SIG,
    REPORT_NEXT_SIG,
    CANCEL_SIG,
    OP_TIMEOUT_SIG,
    CAPTURE_DONE_SIG,
    BENCH_SIG,
    RESET_SIG,
    STATUS_RX_SIG,
    MAX_SIG
};
enum { AO_LOGGER = 1, AO_CONSOLE = 2, AO_SENSOR = 3, AO_CONTROLLER = 4, AO_BUS = 5 };
enum { BUS_INIT, BUS_ACCEL, BUS_ADC };
enum {
    SNAP_BYTES = 792,
    SNAP_CRC = 784,
    SNAP_COMMIT = 788,
    SNAP_BASE = 0x7FD000,
    SNAP_BANK = 4096
};
enum {
    ST_IMU,
    ST_NTC,
    ST_LID,
    ST_COMMAND,
    ST_STORAGE,
    ST_EVENT,
    ST_UART,
    ST_LOOP,
    ST_PERIOD,
    ST_COUNT
};
typedef struct {
    QEvt super;
    uint64_t at;
    uint32_t a, b, c, d;
} DataEvt;
typedef struct {
    QEvt super;
    uint64_t at;
    QActive *reply;
    uint16_t cookie;
    uint8_t op, status, length, data[6];
} BusEvt;
typedef struct {
    QEvt super;
    uint64_t at;
    uint32_t duration, missed, norm;
    int16_t temperature;
    uint8_t kind, status;
} SampleEvt;
typedef struct {
    QEvt super;
    uint64_t at;
    char line[48];
    uint8_t source, invalid;
} LineEvt;
typedef struct {
    QEvt super;
    QActive *reply;
    uint16_t tag;
    char text[192];
} TextEvt;
typedef struct {
    QEvt super;
    uint32_t token;
    _Alignas(8) uint8_t image[SNAP_BYTES];
} SaveEvt;
extern QActive *const AO_Bus, *const AO_Sensor, *const AO_Controller, *const AO_Console,
                                                                          *const AO_Logger;
void Bus_ctor(void);
void Sensor_ctor(void);
void Controller_ctor(void);
void Console_ctor(void);
void Logger_ctor(void);
void App_start(void);
void app_post(QActive *, enum_t, uint64_t, uint32_t, uint32_t);
void app_text(QActive *, uint16_t, Text const *);
bool app_try_text(QActive *, uint16_t, Text const *);
void app_line(char const *);
uint32_t app_ms(uint32_t);
bool app_deadline(uint32_t, uint32_t);
uint32_t app_advance(uint32_t, uint32_t *, uint32_t);
bool image_valid(uint8_t const *);
void image_prepare(uint8_t *, Journal const *, uint32_t);
void image_layout(uint8_t *, Journal const *, uint32_t);
#endif
