#ifdef LR5_DIAGNOSTICS
#include "experiments.h"
#include "app.h"
#include "bsp.h"
#include "semphr.h"
static StaticSemaphore_t mutex_cb;
static SemaphoreHandle_t mutex;
static volatile uint32_t burst, accepted, lost;
void bsp_xp_init(void) { mutex = xSemaphoreCreateMutexStatic(&mutex_cb); }
void bsp_xp_medium(void) {
    uint64_t at = bsp_now();
    while (bsp_now() - at < 40000U) {
    }
}
static void blocking_transfer(uint8_t op, uint32_t a, uint8_t *in, unsigned n) {
    BspSpi t;
    bsp_spi_begin(&t, op, a, NULL, in, n);
    while (bsp_spi_step(&t) != BSP_DONE)
        vTaskDelay(1);
    configASSERT(t.status == IO_OK);
}
static __attribute__((noinline)) void mutex_line(unsigned base, unsigned inherited) {
    Text t;
    text_start(&t, "MUTEX_PI");
    text_key(&t, " base=", base);
    text_key(&t, " inherited_max=", inherited);
    text_key(&t, " after_release=", uxTaskPriorityGet(NULL));
    text_append(&t, "\r\n");
    app_text(NULL, 0, &t);
}
void bsp_xp_bad_write(void) {
    unsigned base = uxTaskPriorityGet(NULL), inherited = base;
    configASSERT(xSemaphoreTake(mutex, portMAX_DELAY) == pdTRUE);
    blocking_transfer(6, 0, NULL, 0);
    blocking_transfer(0x20, 0x7FC000, NULL, 0);
    uint8_t s;
    do {
        unsigned p = uxTaskPriorityGet(NULL);
        if (p > inherited)
            inherited = p;
        blocking_transfer(5, 0, &s, 1);
        if (s & 1)
            vTaskDelay(1);
    } while (s & 1);
    configASSERT(xSemaphoreGive(mutex) == pdTRUE);
    mutex_line(base, inherited);
}
uint32_t bsp_xp_bad_read(uint32_t *wait) {
    uint64_t at = bsp_now();
    configASSERT(xSemaphoreTake(mutex, portMAX_DELAY) == pdTRUE);
    *wait = bsp_now() - at;
    uint8_t id[3];
    blocking_transfer(0x9f, 0, id, 3);
    configASSERT(xSemaphoreGive(mutex) == pdTRUE);
    return bsp_now() - at;
}
void bsp_xp_burst(unsigned m) {
    accepted = lost = 0;
    burst = m;
}
void bsp_xp_counts(uint32_t *a, uint32_t *l) {
    *a = accepted;
    *l = lost;
}
void bsp_xp_tick(void *w) {
    if (!burst)
        return;
    unsigned mode = burst;
    burst = 0;
    BaseType_t *wake = w;
    static QEvt const event = QEVT_INITIALIZER(BENCH_SIG);
    if (mode == XP_POOL_MARGIN) {
        DataEvt *first = NULL;
        for (unsigned i = 0; i < 50; ++i) {
            DataEvt *r;
            Q_NEW_X_FROM_ISR(r, DataEvt, 0, BENCH_SIG);
            if (r) {
                ++accepted;
                first = r;
            } else
                ++lost;
        }
        if (first)
            QACTIVE_POST_FROM_ISR(AO_Logger, &first->super, wake, NULL);
    } else
        for (unsigned i = 0; i < 50; ++i) {
            if (mode == XP_QUEUE_STRICT) {
                QACTIVE_POST_FROM_ISR(AO_Logger, &event, wake, NULL);
                ++accepted;
            } else if (QACTIVE_POST_X_FROM_ISR(AO_Logger, &event, 1, wake, NULL))
                ++accepted;
            else
                ++lost;
        }
}
#endif
