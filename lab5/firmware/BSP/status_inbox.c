#include "app.h"
#include "bsp.h"
#include <limits.h>

/* Preserve every accepted status request without retaining a whole LineEvt
 * while the slow serial response is transmitted. A batch records exact input
 * timestamp extrema/sum; one response is still sent for every request. */
_Static_assert(BSP_STATUS_CAPACITY < UINT8_MAX, "pending status counter range");
_Static_assert(sizeof(BspStatusBatch) == 24, "status batch static budget");
static BspStatusBatch inbox;
static QEvt const available = QEVT_INITIALIZER(STATUS_RX_SIG);
void bsp_status_from_isr(uint64_t at, void *wake) {
    UBaseType_t key = taskENTER_CRITICAL_FROM_ISR();
    if (inbox.pending == BSP_STATUS_CAPACITY)
        goto rejected;
    if (!inbox.count) {
        inbox.first = at;
        inbox.offset_sum = 0;
        inbox.last_offset = 0;
    }
    uint64_t delta;
    if (at < inbox.first) {
        /* Deferred raw RX and the live console can arrive out of timestamp
         * order. Rebase to the minimum origin; retain every request and its
         * exact offset sum/extrema instead of treating a backstep as loss. */
        uint64_t shift = inbox.first - at;
        if (shift > UINT32_MAX - inbox.last_offset)
            goto rejected;
        inbox.offset_sum += shift * inbox.count;
        inbox.last_offset += (uint32_t)shift;
        inbox.first = at;
        delta = 0;
    } else {
        delta = at - inbox.first;
        if (delta > UINT32_MAX)
            goto rejected;
    }
    if (delta > inbox.last_offset)
        inbox.last_offset = (uint32_t)delta;
    inbox.offset_sum += delta;
    if (++inbox.count != 1 ||
        QACTIVE_POST_X_FROM_ISR(AO_Controller, &available, 1, wake, NULL)) {
        ++inbox.pending;
    } else {
        inbox.count = 0;
        goto rejected;
    }
    taskEXIT_CRITICAL_FROM_ISR(key);
    return;
rejected:
    bsp_drop_rx(7);
    taskEXIT_CRITICAL_FROM_ISR(key);
}
void bsp_status_take(BspStatusBatch *out) {
    UBaseType_t key = taskENTER_CRITICAL_FROM_ISR();
    *out = inbox;
    inbox.count = 0;
    inbox.offset_sum = 0;
    taskEXIT_CRITICAL_FROM_ISR(key);
}
void bsp_status_done(void) {
    UBaseType_t key = taskENTER_CRITICAL_FROM_ISR();
    /* The Controller checks its response count before releasing one slot. */
    --inbox.pending;
    taskEXIT_CRITICAL_FROM_ISR(key);
}
