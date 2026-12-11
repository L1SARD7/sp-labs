#include "app.h"
#include "bsp.h"
#include <string.h>
Q_DEFINE_THIS_MODULE("Bus")
typedef struct {
    QActive super;
    QTimeEvt resume, recover;
    QEQueue deferred;
    QEvtPtr deferred_store[3];
    BspI2c transfer;
    QActive *reply;
    uint64_t at;
    uint32_t injected_until;
    uint16_t cookie;
    uint8_t op, failures, injected;
} Bus;
static Bus self;
QActive *const AO_Bus = &self.super;
static QState Bus_initial(Bus *, void const *);
static QState Bus_ready(Bus *, QEvt const *);
static QState Bus_idle(Bus *, QEvt const *);
static QState Bus_transfer(Bus *, QEvt const *);
static QState Bus_fault(Bus *, QEvt const *);
static QEvt const step = QEVT_INITIALIZER(STEP_SIG);
void Bus_ctor(void) {
    Bus *me = &self;
    QActive_ctor(&me->super, Q_STATE_CAST(&Bus_initial));
    QTimeEvt_ctorX(&me->resume, &me->super, STEP_SIG, 0);
    QTimeEvt_ctorX(&me->recover, &me->super, RETRY_SIG, 0);
    QEQueue_init(&me->deferred, me->deferred_store, Q_DIM(me->deferred_store));
}
static void done(Bus *me, IoStatus status) {
    BusEvt *r = Q_NEW(BusEvt, BUS_DONE_SIG);
    r->at = me->at;
    r->reply = NULL;
    r->cookie = me->cookie;
    r->op = me->op;
    r->status = status;
    r->length = me->transfer.used;
    memcpy(r->data, me->transfer.data, 6);
    QACTIVE_POST(me->reply, &r->super, &me->super);
}
static void request(Bus *me, BusEvt const *r) {
    me->reply = r->reply;
    me->cookie = r->cookie;
    me->op = r->op;
    me->at = r->at;
    bsp_i2c_begin(&me->transfer, r->op);
    if (me->injected && !app_deadline(bsp_ms(), me->injected_until))
        me->transfer.status = (IoStatus)me->injected;
    QACTIVE_POST(&me->super, &step, &me->super);
}
static QState Bus_initial(Bus *me, void const *p) {
    (void)p;
    return Q_TRAN(&Bus_idle);
}
static QState Bus_ready(Bus *me, QEvt const *e) {
    if (e->sig == COMMAND_SIG) {
        DataEvt const *r = Q_EVT_CAST(DataEvt);
        me->injected = r->a;
        me->injected_until = bsp_ms() + r->b;
        return Q_HANDLED();
    }
    return Q_SUPER(&QHsm_top);
}
static QState Bus_idle(Bus *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    case BUS_REQ_SIG:
        request(me, Q_EVT_CAST(BusEvt));
        return Q_TRAN(&Bus_transfer);
    default:
        return Q_SUPER(&Bus_ready);
    }
}
static QState Bus_transfer(Bus *me, QEvt const *e) {
    switch (e->sig) {
    case BUS_REQ_SIG:
        Q_ASSERT(QActive_defer(&me->super, &me->deferred, e));
        return Q_HANDLED();
    case STEP_SIG: {
        int p = bsp_i2c_step(&me->transfer);
        if (p == BSP_MORE) {
            QACTIVE_POST(&me->super, &step, &me->super);
            return Q_HANDLED();
        }
        if (p == BSP_WAIT) {
            QTimeEvt_armX(&me->resume, app_ms(1), 0);
            return Q_HANDLED();
        }
        IoStatus s = me->transfer.status;
        if (s == IO_OK && me->op == BUS_INIT && me->transfer.data[0] != 0x68)
            s = IO_BAD_ID;
        done(me, s);
        if (s != IO_OK) {
            if (++me->failures >= 3)
                return Q_TRAN(&Bus_fault);
        } else
            me->failures = 0;
        return Q_TRAN(&Bus_idle);
    }
    case Q_EXIT_SIG:
        (void)QTimeEvt_disarm(&me->resume);
        bsp_i2c_release();
        return Q_HANDLED();
    default:
        return Q_SUPER(&Bus_ready);
    }
}
static QState Bus_fault(Bus *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        QTimeEvt_armX(&me->recover, app_ms(10), 0);
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    case Q_EXIT_SIG:
        (void)QTimeEvt_disarm(&me->recover);
        return Q_HANDLED();
    case BUS_REQ_SIG: {
        BusEvt const *r = Q_EVT_CAST(BusEvt);
        me->reply = r->reply;
        me->cookie = r->cookie;
        me->op = r->op;
        me->at = r->at;
        done(me, me->transfer.status == IO_OK ? IO_BUS : me->transfer.status);
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    }
    case RETRY_SIG:
        me->failures = 0;
        bsp_i2c_release();
        return Q_TRAN(&Bus_idle);
    default:
        return Q_SUPER(&Bus_ready);
    }
}
