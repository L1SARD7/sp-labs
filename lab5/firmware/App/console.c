#include "app.h"
#include "bsp.h"
#include <string.h>
Q_DEFINE_THIS_MODULE("Console")
typedef struct {
    QActive super;
    QEQueue deferred;
    QEvtPtr deferred_store[10];
    TextEvt const *frame;
    Text output;
    PerfStat bench;
    uint64_t bench_at;
    unsigned line, mode, bench_n;
} Console;
static Console self;
QActive *const AO_Console = &self.super;
static QState Console_initial(Console *, void const *);
static QState Console_active(Console *, QEvt const *);
static QState Console_idle(Console *, QEvt const *);
static QState Console_transmitting(Console *, QEvt const *);
static QEvt const benchEvt = QEVT_INITIALIZER(BENCH_SIG);
void Console_ctor(void) {
    Console *me = &self;
    QActive_ctor(&me->super, Q_STATE_CAST(&Console_initial));
    QEQueue_init(&me->deferred, me->deferred_store, Q_DIM(me->deferred_store));
}
static void start_line(Console *me) { bsp_uart_start(me->output.bytes); }
static bool native(Console *me) {
    bool more = me->mode == 1 ? bsp_tasks_line(me->line++, &me->output)
                              : bsp_qstat_line(me->line++, &me->output);
    if (more)
        start_line(me);
    else
        me->mode = 0;
    return more;
}
static QState Console_initial(Console *me, void const *p) {
    (void)p;
    return Q_TRAN(&Console_idle);
}
static QState Console_active(Console *me, QEvt const *e) {
    switch (e->sig) {
#ifdef LR5_DIAGNOSTICS
    case RESET_SIG: {
        extern void bsp_xp_medium(void);
        bsp_xp_medium();
        return Q_HANDLED();
    }
#endif
    case BENCH_SIG:
        perf_add(&me->bench, (uint32_t)(bsp_now() - me->bench_at));
        if (++me->bench_n < 50) {
            me->bench_at = bsp_now();
            QACTIVE_POST(&me->super, &benchEvt, &me->super);
        } else {
            Text t;
            perf_format(&t, "OS_STAT name=", "notify_dispatch", &me->bench);
            text_append(&t, "\r\n");
            app_text(NULL, 0, &t);
        }
        return Q_HANDLED();
    default:
        return Q_SUPER(&QHsm_top);
    }
}
static QState Console_idle(Console *me, QEvt const *e) {
    switch (e->sig) {
    case Q_ENTRY_SIG:
        (void)QActive_recall(&me->super, &me->deferred);
        return Q_HANDLED();
    case TEXT_SIG:
        Q_NEW_REF(me->frame, TextEvt);
        Q_ASSERT(me->frame != NULL);
        bsp_uart_start(me->frame->text);
        return Q_TRAN(&Console_transmitting);
    case COMMAND_SIG: {
        LineEvt const *r = Q_EVT_CAST(LineEvt);
        if (r->invalid)
            text_start(&me->output, r->invalid == 1 ? "ERROR: use English.\r\n> "
                                                    : "ERROR: line too long\r\n> ");
        else {
            text_start(&me->output, "CMD received=\"");
            text_append(&me->output, r->line);
            text_append(&me->output, "\"\r\n> ");
            if (!strcmp(r->line, "tasks")) {
                bsp_tasks_begin();
                me->mode = 1;
                me->line = 0;
            } else if (!strcmp(r->line, "qstat")) {
                me->mode = 2;
                me->line = 0;
                app_post(AO_Logger, COMMAND_SIG, 0, 0, 0);
            } else if (!strcmp(r->line, "os bench")) {
                me->bench = (PerfStat){0};
                me->bench_n = 0;
                me->bench_at = bsp_now();
                QACTIVE_POST(&me->super, &benchEvt, &me->super);
            }
        }
        start_line(me);
        QACTIVE_POST(AO_Controller, e, &me->super);
        return Q_TRAN(&Console_transmitting);
    }
    case TX_DONE_SIG:
        return Q_HANDLED();
    default:
        return Q_SUPER(&Console_active);
    }
}
static QState Console_transmitting(Console *me, QEvt const *e) {
    switch (e->sig) {
    case TEXT_SIG:
    case COMMAND_SIG:
        if (!QActive_defer(&me->super, &me->deferred, e)) {
            bsp_drop_text();
            if (e->sig == TEXT_SIG) {
                TextEvt const *r = Q_EVT_CAST(TextEvt);
                if (r->reply)
                    app_post(r->reply, TX_ACK_SIG, 0, r->tag, 1);
            }
        }
        return Q_HANDLED();
    case TX_DONE_SIG:
        if (me->frame) {
            QActive *reply = me->frame->reply;
            uint16_t tag = me->frame->tag;
            Q_DELETE_REF(me->frame);
            if (reply)
                app_post(reply, TX_ACK_SIG, bsp_now(), tag, 0);
        }
        if (me->mode && native(me))
            return Q_HANDLED();
        return Q_TRAN(&Console_idle);
    default:
        return Q_SUPER(&Console_active);
    }
}
