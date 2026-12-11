#include "app.h"
#include "bsp.h"
#include <string.h>
Q_DEFINE_THIS_MODULE("Logger")
typedef struct {
    QActive super;
    QTimeEvt resume, poll;
    QEQueue deferred;
    QEvtPtr deferred_store[2];
    BspSpi transfer;
    uint8_t image[SNAP_BYTES], status_byte, id[3];
    uint64_t started;
    uint32_t generation;
    /* During programming only crc is live; readback/VERIFY restore last_count. */
    union { uint32_t last_count, crc; };
    uint32_t token, deadline, cancelled;
    uint16_t offset, chunk;
    int8_t active, bank;
    uint8_t mode, stage, after_poll;
    bool verify_deferred;
} Logger;
enum { BOOT, VERIFY, SAVE };
static Logger self;
/* Snapshot word offsets and the private image are word aligned. Use memcpy
 * to preserve C aliasing rules while allowing a single native word store. */
_Static_assert(offsetof(Logger, image) % 4 == 0 && SNAP_CRC % 4 == 0 &&
               SNAP_COMMIT % 4 == 0, "private snapshot word alignment");
static inline __attribute__((always_inline)) void image_word(Logger *me, unsigned at,
                                                           uint32_t value) {
#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
    memcpy(__builtin_assume_aligned(me->image + at, 4), &value, sizeof(value));
#else
    put_u32(me->image + at, value);
#endif
}
/* Fixed aligned banks and 32-byte payload chunks never cross a NOR page;
 * the four-byte commit also remains inside its page. */
_Static_assert((SNAP_BASE % 256) == 0 && (SNAP_BANK % 256) == 0 &&
               (SNAP_COMMIT % 256) <= 252, "snapshot NOR page alignment");
QActive *const AO_Logger = &self.super;
static QState Logger_initial(Logger *, void const *);
static QState Logger_active(Logger *, QEvt const *);
static QState Logger_idle(Logger *, QEvt const *);
static QState Logger_identifying(Logger *, QEvt const *);
static QState Logger_reading(Logger *, QEvt const *);
static QState Logger_erasing(Logger *, QEvt const *);
static QState Logger_programming(Logger *, QEvt const *);
static QState Logger_polling(Logger *, QEvt const *);
static QEvt const step = QEVT_INITIALIZER(STEP_SIG);
void Logger_ctor(void) {
    Logger *me = &self;
    QActive_ctor(&me->super, Q_STATE_CAST(&Logger_initial));
    QTimeEvt_ctorX(&me->resume, &me->super, STEP_SIG, 0);
    QTimeEvt_ctorX(&me->poll, &me->super, RETRY_SIG, 0);
    QEQueue_init(&me->deferred, me->deferred_store, Q_DIM(me->deferred_store));
    me->active = -1;
}
static void start(Logger *me, uint8_t op, uint32_t addr, uint8_t const *out, uint8_t *in,
                  unsigned n) {
    bsp_spi_begin(&me->transfer, op, addr, out, in, n);
    QACTIVE_POST(&me->super, &step, &me->super);
}
static bool progressing(Logger *me) {
    int p = bsp_spi_step(&me->transfer);
    if (p == BSP_MORE)
        QACTIVE_POST(&me->super, &step, &me->super);
    else if (p == BSP_WAIT)
        QTimeEvt_armX(&me->resume, app_ms(1), 0);
    return p != BSP_DONE;
}
static uint32_t address(Logger const *me) { return SNAP_BASE + (uint32_t)me->bank * SNAP_BANK; }
static void saved(Logger *me, IoStatus s) {
    bsp_probe(2, false);
    DataEvt *r = Q_NEW(DataEvt, SAVE_DONE_SIG);
    r->at = me->started;
    r->a = (uint32_t)(bsp_now() - me->started);
    r->b = me->generation;
    r->c = s;
    r->d = me->token;
    QACTIVE_POST(AO_Controller, &r->super, &me->super);
}
static void verified(Logger *me, IoStatus s) {
    Text t;
    text_start(&t, "SAVED status=");
    text_append(&t, io_status_name(s));
    text_key(&t, " generation=", me->generation);
    text_key(&t, " records=", me->last_count);
    text_append(&t, "\r\n");
    app_text(NULL, 0, &t);
}
static QState Logger_initial(Logger *me, void const *p) {
    (void)p;
    return Q_TRAN(&Logger_identifying);
}
static QState Logger_active(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        QTimeEvt_armX(&me->resume, app_ms(1), 0);
        return Q_HANDLED();
    case VERIFY_SIG:
        if (me->verify_deferred)
            return Q_HANDLED();
        me->verify_deferred = true; /* fall through */
    case SAVE_SIG:
        Q_ASSERT(QActive_defer(&me->super, &me->deferred, e));
        return Q_HANDLED();
    case ALARM_SIG: {
        Text t;
        text_start(&t, "ALARM_ACK");
        text_key(&t, " t_us=", bsp_now());
        text_append(&t, "\r\n");
        app_text(NULL, 0, &t);
        return Q_HANDLED();
    }
    case CANCEL_SIG:
        me->cancelled = Q_EVT_CAST(DataEvt)->a;
        if (me->mode == SAVE && me->token == me->cancelled) {
            bsp_spi_cancel();
            (void)QTimeEvt_disarm(&me->resume);
            (void)QTimeEvt_disarm(&me->poll);
            saved(me, IO_TIMEOUT);
            return Q_TRAN(&Logger_idle);
        }
        return Q_HANDLED();
    case COMMAND_SIG: {
        Text t;
        text_start(&t, "DEFER Logger");
        text_key(&t, " min_free=", me->deferred.nMin);
        text_append(&t, " capacity=3\r\n");
        app_text(NULL, 0, &t);
        return Q_HANDLED();
    }
    default:
        return Q_SUPER(&QHsm_top);
    }
}
static QState Logger_idle(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        (void)QTimeEvt_disarm(&me->resume);
        (void)QTimeEvt_disarm(&me->poll);
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    case SAVE_SIG: {
        SaveEvt const *r = Q_EVT_CAST(SaveEvt);
        me->token = r->token;
        if (me->token == me->cancelled) {
            me->started = bsp_now();
            saved(me, IO_TIMEOUT);
            (void)QActive_recall(&me->super, &me->deferred);
            return Q_HANDLED();
        }
        memcpy(me->image, r->image, SNAP_BYTES);
        me->crc = UINT32_MAX;
        me->mode = SAVE;
        me->bank = me->active == 0 ? 1 : 0;
        me->started = bsp_now();
        me->offset = me->stage = 0;
        bsp_probe(2, true);
        return Q_TRAN(&Logger_erasing);
    }
    case VERIFY_SIG:
        me->verify_deferred = false;
        me->mode = VERIFY;
        me->bank = 0;
        me->active = -1;
        me->generation = me->last_count = 0;
        return Q_TRAN(&Logger_reading);
    case STEP_SIG:
    case RETRY_SIG:
        return Q_HANDLED();
    default:
        return Q_SUPER(&Logger_active);
    }
}
static QState Logger_identifying(Logger *me, QEvt const *e) {
    if (e->sig == STEP_SIG) {
        if (!me->stage) {
            me->stage = 1;
            start(me, 0x9f, 0, NULL, me->id, 3);
            return Q_HANDLED();
        }
        if (progressing(me))
            return Q_HANDLED();
        IoStatus s = me->transfer.status;
        if (s == IO_OK && (me->id[0] != 0xEF || me->id[1] != 0x40 || me->id[2] != 0x17))
            s = IO_BAD_ID;
        if (s != IO_OK) {
            app_post(AO_Controller, FLASH_READY_SIG, bsp_now(), s, 0);
            return Q_TRAN(&Logger_idle);
        }
        me->mode = BOOT;
        me->bank = 0;
        return Q_TRAN(&Logger_reading);
    }
    return Q_SUPER(&Logger_active);
}
static QState Logger_reading(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        me->offset = 0;
        start(me, 0x03, address(me), NULL, me->image, 32);
        return Q_HANDLED();
    case STEP_SIG:
        if (progressing(me))
            return Q_HANDLED();
        if (me->transfer.status != IO_OK) {
            if (me->mode == SAVE)
                saved(me, me->transfer.status);
            else if (me->mode == BOOT)
                app_post(AO_Controller, FLASH_READY_SIG, bsp_now(), me->transfer.status,
                         me->generation);
            else
                verified(me, me->transfer.status);
            return Q_TRAN(&Logger_idle);
        }
        me->offset += me->transfer.length;
        if (me->offset < SNAP_BYTES) {
            unsigned n = SNAP_BYTES - me->offset;
            if (n > 32)
                n = 32;
            start(me, 0x03, address(me) + me->offset, NULL, me->image + me->offset, n);
            return Q_HANDLED();
        }
        if (me->mode == SAVE) {
            IoStatus s = image_valid(me->image) ? IO_OK : IO_VERIFY;
            if (s == IO_OK) {
                me->active = me->bank;
                me->generation = get_u32(me->image + 4);
                me->last_count = get_u32(me->image + 8);
            }
            saved(me, s);
            return Q_TRAN(&Logger_idle);
        }
        if (image_valid(me->image) &&
            (me->active < 0 || (int32_t)(get_u32(me->image + 4) - me->generation) > 0)) {
            me->active = me->bank;
            me->generation = get_u32(me->image + 4);
            me->last_count = get_u32(me->image + 8);
        }
        if (me->bank == 0) {
            me->bank = 1;
            return Q_TRAN(&Logger_reading);
        }
        if (me->mode == BOOT)
            app_post(AO_Controller, FLASH_READY_SIG, bsp_now(), IO_OK, me->generation);
        else
            verified(me, IO_OK);
        return Q_TRAN(&Logger_idle);
    default:
        return Q_SUPER(&Logger_active);
    }
}
static QState Logger_erasing(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        me->stage = 0;
        start(me, 0x06, 0, NULL, NULL, 0);
        return Q_HANDLED();
    case STEP_SIG:
        if (progressing(me))
            return Q_HANDLED();
        if (me->transfer.status != IO_OK) {
            saved(me, me->transfer.status);
            return Q_TRAN(&Logger_idle);
        }
        if (!me->stage++) {
            start(me, 0x20, address(me), NULL, NULL, 0);
            return Q_HANDLED();
        }
        me->after_poll = 0;
        return Q_TRAN(&Logger_polling);
    default:
        return Q_SUPER(&Logger_active);
    }
}
static QState Logger_programming(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        me->stage = 0;
        start(me, 0x06, 0, NULL, NULL, 0);
        return Q_HANDLED();
    case STEP_SIG:
        if (progressing(me))
            return Q_HANDLED();
        if (me->transfer.status != IO_OK) {
            saved(me, me->transfer.status);
            return Q_TRAN(&Logger_idle);
        }
        if (!me->stage++) {
            unsigned n = me->offset < SNAP_COMMIT ? SNAP_COMMIT - me->offset : 4;
            if (n > 32)
                n = 32;
            me->chunk = n;
            unsigned word_at = SNAP_COMMIT;
            uint32_t word_value = 0xA53CC35A;
            if (me->offset < SNAP_COMMIT) {
                /* CRC occupies the last four bytes of the final payload
                 * chunk. Updating this private word earlier cannot send it
                 * to NOR before its final value is ready. */
                _Static_assert(SNAP_COMMIT == SNAP_CRC + 4 &&
                               (SNAP_CRC % 32) <= 28, "CRC stays in one chunk");
                unsigned k = n == 32 ? 32U : n - 4U;
                me->crc = crc32_update(me->crc, me->image + me->offset, k);
                word_at = SNAP_CRC;
                word_value = ~me->crc;
            }
            image_word(me, word_at, word_value);
            start(me, 0x02, address(me) + me->offset, me->image + me->offset, NULL, n);
            return Q_HANDLED();
        }
#ifdef LR5_POWER_CUT
        /* Every program offset is a multiple of four. OR==1 therefore
         * means generation1 AND offset0, including generation wrap. */
        if ((me->generation | me->offset) == 1U)
            bsp_power_cut();
#endif
        me->offset += me->chunk;
        me->after_poll = 1;
        return Q_TRAN(&Logger_polling);
    default:
        return Q_SUPER(&Logger_active);
    }
}
static QState Logger_polling(Logger *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        me->deadline = bsp_ms() + 600U;
        QTimeEvt_armX(&me->poll, app_ms(1), 0);
        return Q_HANDLED();
    case Q_EXIT_SIG:
        (void)QTimeEvt_disarm(&me->poll);
        return Q_HANDLED();
    case RETRY_SIG:
        start(me, 0x05, 0, NULL, &me->status_byte, 1);
        return Q_HANDLED();
    case STEP_SIG:
        if (progressing(me))
            return Q_HANDLED();
        if (me->transfer.status != IO_OK ||
            app_deadline(bsp_ms(), me->deadline)) {
            saved(me, me->transfer.status == IO_OK ? IO_TIMEOUT : me->transfer.status);
            return Q_TRAN(&Logger_idle);
        }
        if (me->status_byte & 1U) {
            QTimeEvt_armX(&me->poll, app_ms(1), 0);
            return Q_HANDLED();
        }
        if (me->after_poll && me->offset == SNAP_BYTES)
            return Q_TRAN(&Logger_reading);
        return Q_TRAN(&Logger_programming);
    default:
        return Q_SUPER(&Logger_active);
    }
}
