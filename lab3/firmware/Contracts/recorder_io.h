#ifndef RECORDER_IO_H
#define RECORDER_IO_H
#include "transport.h"

typedef struct {
    uint32_t arrived_us;
    uint8_t byte;
    uint8_t source;
} RxByte;

typedef enum {
    PROBE_LOOP, PROBE_IMU, PROBE_LONG, PROBE_REACT, PROBE_STRESS
} Probe;

typedef struct {
    const LabIo *base;
    uint64_t (*now_us)(void *context);
    bool (*receive)(void *context, RxByte *byte);
    bool (*take_probe_event)(void *context, uint64_t *at_us);
    void (*probe)(void *context, Probe channel, bool high);
    uint32_t (*rx_dropped)(void *context);
    uint32_t (*rx_overruns)(void *context);
    uint32_t (*event_dropped)(void *context);
    uint32_t (*stack_used)(void *context);
    uint32_t (*heap_attempts)(void *context);
    const char *build_id;
    const char *domain;
} RecorderIo;
#endif
