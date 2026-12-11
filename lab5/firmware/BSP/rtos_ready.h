#ifndef LR4_RTOS_READY_H
#define LR4_RTOS_READY_H

/* Application-supplied FreeRTOS task-selection backend; ARM_CM0 is unchanged.
 * Record/reset maintain the kernel bitmap, but selection reads the actual
 * Ready queues. With five priorities the bounded scan needs no CLZ or cache
 * repair. Do not overwrite a newer bitmap from a selection snapshot. */
#if configMAX_PRIORITIES > 32
#error Ready bitmap requires at most 32 priorities
#endif
#define configUSE_PORT_OPTIMISED_TASK_SELECTION 1
/* Keep the kernel bitmap. Selection and the independent guard still read
 * actual Ready queues, without another diagnostic MMIO read per switch. */
__attribute__((noreturn)) void rtos_ready_failure(uint32_t state);
#define portRECORD_READY_PRIORITY(priority, bitmap) ((bitmap) |= UINT32_C(1) << (priority))
#define portRESET_READY_PRIORITY(priority, bitmap) ((bitmap) &= ~(UINT32_C(1) << (priority)))
/* Force fresh queue counts in both the selector and its separate guard. */
#define lr4_ready_empty(priority)                                                                  \
    listLIST_IS_EMPTY((const volatile List_t *)&pxReadyTasksLists[(priority)])
#define portGET_HIGHEST_PRIORITY(priority, bitmap)                                                 \
    do {                                                                                           \
        (priority) = configMAX_PRIORITIES - 1;                                                     \
        while (lr4_ready_empty(priority) != pdFALSE) {                                             \
            if ((priority) == 0)                                                                   \
                rtos_ready_failure(UINT32_C(0xff00));                                              \
            --(priority);                                                                          \
        }                                                                                          \
    } while (0)
#endif
