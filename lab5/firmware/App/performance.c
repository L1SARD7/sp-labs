#include "performance.h"
#ifdef LAB4_RTOS
#include "rtos_app.h"
#define LOCK() const uint32_t mask = rtos_lock()
#define UNLOCK() rtos_unlock(mask)
#else
#define LOCK() ((void)0)
#define UNLOCK() ((void)0)
#endif

__attribute__((noinline, noclone)) void perf_format(Text *t, char const *prefix,
                                                  char const *name, PerfStat const *p) {
    text_start(t, prefix);
    text_append(t, name);
    text_key(t, " n=", p->count);
    text_key(t, " min_us=", p->count ? p->min : 0);
    text_key(t, " avg_us=", p->count ? p->sum / p->count : 0);
    text_key(t, " max_us=", p->max);
}

void perf_add(PerfStat *stat, uint32_t us) {
    LOCK();
    if (!stat->count || us < stat->min) {
        stat->min = us;
    }
    if (us > stat->max) {
        stat->max = us;
    }
    stat->sum += us;
    ++stat->count;
    UNLOCK();
}

bool period_due(uint64_t now, uint64_t *next, uint32_t period, uint32_t *skipped) {
    if (now < *next) {
        return false;
    }
    *skipped = (uint32_t)((now - *next) / period);
    *next += ((uint64_t)*skipped + 1U) * period;
    return true;
}

void jitter_add(Jitter *jitter, uint64_t now, uint32_t period, uint32_t skipped) {
    LOCK();
    jitter->missed += skipped;
    if (jitter->started) {
        const int32_t value = (int32_t)(now - jitter->previous) - (int32_t)period;
        if (!jitter->count || value < jitter->min) {
            jitter->min = value;
        }
        if (!jitter->count || value > jitter->max) {
            jitter->max = value;
        }
        const uint32_t magnitude = (uint32_t)(value < 0 ? -(int64_t)value : value);
        const unsigned bin = magnitude < 100      ? 0
                             : magnitude < 1000   ? 1
                             : magnitude < 5000   ? 2
                             : magnitude < 20000  ? 3
                             : magnitude < 100000 ? 4
                                                  : 5;
        ++jitter->bins[bin];
        jitter->absolute_sum += magnitude;
        ++jitter->count;
    }
    jitter->previous = now;
    jitter->started = true;
    UNLOCK();
}
