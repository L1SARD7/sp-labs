#include "app.h"
#include "bsp.h"
typedef union {
    DataEvt data;
    BusEvt bus;
    SampleEvt sample;
} SmallEvt;
static QF_MPOOL_EL(SmallEvt) small_pool[8];
static QF_MPOOL_EL(LineEvt) line_pool[2];
/* A startup fault can overlap SELFTEST, RUN and CONSOLE_READY. */
static QF_MPOOL_EL(TextEvt) text_pool[4];
static QF_MPOOL_EL(SaveEvt) save_pool[1];
static QSubscrList subscriptions[MAX_PUB_SIG];
static QEvtPtr bus_queue[6], sensor_queue[6], controller_queue[12], console_queue[12],
    logger_queue[6];
static StackType_t bus_stack[144], sensor_stack[144], controller_stack[224], console_stack[158],
    logger_stack[176];
void App_start(void) {
    QF_init();
    QF_poolInit(small_pool, sizeof(small_pool), sizeof(small_pool[0]));
    QF_poolInit(line_pool, sizeof(line_pool), sizeof(line_pool[0]));
    QF_poolInit(text_pool, sizeof(text_pool), sizeof(text_pool[0]));
    QF_poolInit(save_pool, sizeof(save_pool), sizeof(save_pool[0]));
    QActive_psInit(subscriptions, Q_DIM(subscriptions));
    Bus_ctor();
    Sensor_ctor();
    Controller_ctor();
    Console_ctor();
    Logger_ctor();
#define START(ao, p, q, s, n)                                                                      \
    do {                                                                                           \
        QActive_setAttr((ao), TASK_NAME_ATTR, (n));                                                \
        QActive_start((ao), (p), (q), Q_DIM(q), (s), sizeof(s), NULL);                             \
        bsp_register((ao), Q_DIM(s), Q_DIM(q));                                                    \
    } while (0)
    START(AO_Logger, 1, logger_queue, logger_stack, "Logger");
    START(AO_Console, 2, console_queue, console_stack, "Console");
    START(AO_Sensor, 3, sensor_queue, sensor_stack, "Sensor");
    /* Sensor3 must preempt command formatting and journal policy in Controller2. */
    START(AO_Controller, QF_prioSpec(4, 2), controller_queue, controller_stack, "Controller");
    START(AO_Bus, QF_prioSpec(5, 4), bus_queue, bus_stack, "Bus");
}
#ifndef LR5_HOST
int main(void) {
    bsp_init();
    App_start();
    return QF_run();
}
#endif
