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
/* Cached bitmap, PRIMASK (bit 8), and raw SHPR3[31:16]. The cached bitmap is
 * diagnostic data; it is no longer the authority for queue selection. */
extern volatile uint32_t lr4_ready_observed;
__attribute__((noreturn)) void rtos_ready_failure(uint32_t state);
static inline uint32_t lr4_ready_observe(uint32_t bits) {
#ifndef LR4_HOST
    uint32_t mask;
    __asm volatile("mrs %0, primask" : "=r"(mask) :: "memory");
    bits |= mask << 8;
    bits |= *(volatile uint32_t *)UINT32_C(0xe000ed20) & UINT32_C(0xffff0000);
#endif
    return bits;
}
#define portRECORD_READY_PRIORITY(priority, bitmap) \
    ((bitmap) |= UINT32_C(1) << (priority))
#define portRESET_READY_PRIORITY(priority, bitmap) \
    ((bitmap) &= ~(UINT32_C(1) << (priority)))
/* Force fresh queue counts in both the selector and its separate guard. */
#define lr4_ready_empty(priority) \
    listLIST_IS_EMPTY((const volatile List_t *)&pxReadyTasksLists[(priority)])
#define portGET_HIGHEST_PRIORITY(priority, bitmap) do { \
    lr4_ready_observed = lr4_ready_observe((uint32_t)(bitmap)); \
    (priority) = configMAX_PRIORITIES - 1; \
    while (lr4_ready_empty(priority) != pdFALSE) { \
        if ((priority) == 0) rtos_ready_failure(UINT32_C(0xff00)); \
        --(priority); \
    } \
} while (0)
#endif
