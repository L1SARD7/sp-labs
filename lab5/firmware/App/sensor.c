#include "app.h"
#include "bsp.h"
#include "mpu6050.h"
#include "ntc.h"
Q_DEFINE_THIS_MODULE("Sensor")
typedef struct {
    QActive super;
    QTimeEvt period, retry, ntc, adc;
    uint64_t sample_at, adc_at;
    uint32_t missed, period_ms, next_poll_ms, next_ntc_ms, ntc_missed;
    uint16_t cookie;
    uint8_t op, failures;
    bool initialized, announced, adc_pending, paused, pending;
} Sensor;
static Sensor self;
QActive *const AO_Sensor = &self.super;
static QState Sensor_initial(Sensor *, void const *);
static QState Sensor_active(Sensor *, QEvt const *);
static QState Sensor_idle(Sensor *, QEvt const *);
static QState Sensor_waiting(Sensor *, QEvt const *);
static QState Sensor_fault(Sensor *, QEvt const *);
void Sensor_ctor(void) {
    Sensor *me = &self;
    QActive_ctor(&me->super, Q_STATE_CAST(&Sensor_initial));
    QTimeEvt_ctorX(&me->period, &me->super, PERIOD_SIG, 0);
    QTimeEvt_ctorX(&me->retry, &me->super, RETRY_SIG, 0);
    QTimeEvt_ctorX(&me->ntc, &me->super, HOUSE_SIG, 0);
    QTimeEvt_ctorX(&me->adc, &me->super, STEP_SIG, 0);
    me->period_ms = 20;
}
static void request(Sensor *me) {
    me->sample_at = bsp_now();
    uint32_t due = app_advance(bsp_ms(), &me->next_poll_ms,
                               me->period_ms);
    if (due)
        me->missed += due - 1U;
    me->pending = true;
    me->op = me->initialized ? BUS_ACCEL : BUS_INIT;
    BusEvt *r = Q_NEW(BusEvt, BUS_REQ_SIG);
    r->at = me->sample_at;
    r->reply = &me->super;
    r->cookie = ++me->cookie;
    r->op = me->op;
    r->status = r->length = 0;
    bsp_probe(1, true);
    QACTIVE_POST(AO_Bus, &r->super, &me->super);
}
static void sample(Sensor *me, IoStatus status, uint32_t norm) {
    SampleEvt *r = Q_NEW(SampleEvt, SAMPLE_SIG);
    r->at = me->sample_at;
    r->duration = (uint32_t)(bsp_now() - me->sample_at);
    r->missed = me->missed;
    r->norm = norm;
    r->temperature = 0;
    r->kind = 0;
    r->status = status;
    me->missed = 0;
    QACTIVE_PUBLISH(&r->super, &me->super);
    bsp_probe(1, false);
    if (!me->announced) {
        me->announced = true;
        me->paused = true;
        (void)QTimeEvt_disarm(&me->period);
        app_post(AO_Controller, SENSOR_READY_SIG, bsp_now(), status, norm);
    }
}
static void poll_arm(Sensor *me) {
    if (me->paused || me->pending)
        return;
    uint32_t now = bsp_ms();
    me->missed += app_advance(now, &me->next_poll_ms, me->period_ms);
    (void)QTimeEvt_rearm(&me->period, app_ms(me->next_poll_ms - now));
}
static QState Sensor_initial(Sensor *me, void const *p) {
    (void)p;
    return Q_TRAN(&Sensor_idle);
}
static QState Sensor_active(Sensor *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        me->next_poll_ms = bsp_ms() + 1U;
        me->next_ntc_ms = me->next_poll_ms + 1U;
        QTimeEvt_armX(&me->ntc, app_ms(2), 0);
        return Q_HANDLED();
    case HOUSE_SIG: {
        uint32_t now = bsp_ms();
        uint32_t due = app_advance(now, &me->next_ntc_ms, 1000);
        (void)QTimeEvt_rearm(&me->ntc, app_ms(me->next_ntc_ms - now));
        if (!due)
            return Q_HANDLED();
        me->ntc_missed += due - 1U;
        if (!me->adc_pending) {
            me->adc_pending = true;
            bsp_adc_start();
            me->adc_at = bsp_now();
            QTimeEvt_armX(&me->adc, app_ms(1), 0);
        } else
            ++me->ntc_missed;
        return Q_HANDLED();
    }
    case STEP_SIG: {
        if (!me->adc_pending)
            return Q_HANDLED();
        uint16_t raw;
        IoStatus s = IO_TIMEOUT;
        int16_t temperature = 0;
        if (!bsp_adc_read(&raw)) {
            if (bsp_now() - me->adc_at < 15000U) {
                (void)QTimeEvt_rearm(&me->adc, app_ms(1));
                return Q_HANDLED();
            }
        } else
            s = ntc_convert(raw, &temperature);
        me->adc_pending = false;
        (void)QTimeEvt_disarm(&me->adc);
        SampleEvt *r = Q_NEW(SampleEvt, SAMPLE_SIG);
        r->at = me->adc_at;
        r->duration = (uint32_t)(bsp_now() - me->adc_at);
        r->missed = me->ntc_missed;
        me->ntc_missed = 0;
        r->norm = 0;
        r->temperature = temperature;
        r->kind = 1;
        r->status = s;
        QACTIVE_PUBLISH(&r->super, &me->super);
        return Q_HANDLED();
    }
    case PHASE_SIG: {
        DataEvt const *r = Q_EVT_CAST(DataEvt);
        me->paused = false;
        me->period_ms = r->a;
        (void)QTimeEvt_disarm(&me->period);
        me->next_poll_ms = bsp_ms() + 1U;
        poll_arm(me);
        if (r->b) {
            (void)QTimeEvt_disarm(&me->ntc);
            me->next_ntc_ms = bsp_ms() + 2U;
            me->ntc_missed = 0;
            QTimeEvt_armX(&me->ntc, app_ms(2), 0);
            (void)QTimeEvt_disarm(&me->adc);
            me->adc_pending = false;
        }
        me->missed = 0;
        return Q_HANDLED();
    }
    default:
        return Q_SUPER(&QHsm_top);
    }
}
static QState Sensor_idle(Sensor *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        poll_arm(me);
        return Q_HANDLED();
    case PERIOD_SIG:
        if (me->paused)
            return Q_HANDLED();
        if (!app_deadline(bsp_ms(), me->next_poll_ms)) {
            poll_arm(me);
            return Q_HANDLED();
        }
        request(me);
        return Q_TRAN(&Sensor_waiting);
    default:
        return Q_SUPER(&Sensor_active);
    }
}
static QState Sensor_waiting(Sensor *me, QEvt const *e) {
    switch (e->sig) {
    case BUS_DONE_SIG: {
        BusEvt const *r = Q_EVT_CAST(BusEvt);
        if (r->cookie != me->cookie)
            return Q_HANDLED();
        me->pending = false;
        IoStatus s = (IoStatus)r->status;
        if (s == IO_OK && me->op == BUS_INIT) {
            me->initialized = true;
            request(me);
            return Q_HANDLED();
        }
        if (s == IO_OK)
            Q_ASSERT(r->length == 6);
        uint32_t norm = s == IO_OK ? mpu6050_decode_accel_4g(r->data).norm_mg : 0;
        sample(me, s, norm);
        if (s == IO_OK) {
            me->failures = 0;
            return Q_TRAN(&Sensor_idle);
        }
        if (me->failures < 3)
            ++me->failures;
        if (me->failures == 3) {
            me->initialized = false;
            return Q_TRAN(&Sensor_fault);
        }
        return Q_TRAN(&Sensor_idle);
    }
    default:
        return Q_SUPER(&Sensor_active);
    }
}
static QState Sensor_fault(Sensor *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        (void)QTimeEvt_disarm(&me->period);
        QTimeEvt_armX(&me->retry, app_ms(100), 0);
        return Q_HANDLED();
    case Q_EXIT_SIG:
        (void)QTimeEvt_disarm(&me->retry);
        return Q_HANDLED();
    case RETRY_SIG:
        request(me);
        return Q_TRAN(&Sensor_waiting);
    default:
        return Q_SUPER(&Sensor_active);
    }
}
