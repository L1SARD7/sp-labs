#include "app.h"
#include "bsp.h"

/* Only the QP port's xTaskCreateStatic calls are routed here. The FreeRTOS
 * IDLE task keeps its original entry. No upstream source is modified. */
typedef struct {
    TaskFunction_t entry;
    void *parameter;
} TaskStart;

static TaskStart starts[QF_MAX_ACTIVE];
static unsigned used;

static void task_entry(void *parameter) {
    TaskStart const *start = parameter;
    /* SVC has restored this task's PSP. Release the BSP's bootstrap gate
     * before QP can block on its initially empty event queue. */
    bsp_task_enter(start->parameter);
    start->entry(start->parameter);
    bsp_fatal("task_return", 1);
}

TaskHandle_t bsp_qp_create_static(TaskFunction_t entry, char const *name,
                                  configSTACK_DEPTH_TYPE depth, void *parameter,
                                  UBaseType_t priority, StackType_t *stack, StaticTask_t *tcb) {
    configASSERT(used < QF_MAX_ACTIVE);
    TaskStart *start = &starts[used++];
    *start = (TaskStart){entry, parameter};
    return xTaskCreateStatic(task_entry, name, depth, start, priority, stack, tcb);
}
