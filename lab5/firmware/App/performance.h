#ifndef RECORDER_PERFORMANCE_H
#define RECORDER_PERFORMANCE_H
#include <stdbool.h>
#include <stdint.h>
#include "text.h"

typedef struct {
    uint64_t sum;
    uint32_t count, min, max;
} PerfStat;
typedef struct {
    uint64_t previous;
    uint64_t absolute_sum;
    int32_t min, max;
    uint32_t count, missed;
    uint32_t bins[6];
    bool started;
} Jitter;

void perf_add(PerfStat *stat, uint32_t us);
void perf_format(Text *, char const *, char const *, PerfStat const *);
bool period_due(uint64_t now, uint64_t *next, uint32_t period, uint32_t *skipped);
void jitter_add(Jitter *jitter, uint64_t now, uint32_t period, uint32_t skipped);
#endif
