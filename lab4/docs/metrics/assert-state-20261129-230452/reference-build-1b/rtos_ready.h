#ifndef LR4_RTOS_READY_H
#define LR4_RTOS_READY_H

/* Application-supplied FreeRTOS task-selection backend. The official ARM_CM0
 * port remains unmodified. Use a software bitmap; Cortex-M0+ has no CLZ.
 * Record/reset run inside the kernel's existing critical sections. Selection
 * reads the bitmap without writing an older numeric maximum back over it. */
#if configMAX_PRIORITIES > 32
#error Ready bitmap requires at most 32 priorities
#endif
#define configUSE_PORT_OPTIMISED_TASK_SELECTION 1
#define portRECORD_READY_PRIORITY(priority, bitmap) \
    ((bitmap) |= UINT32_C(1) << (priority))
#define portRESET_READY_PRIORITY(priority, bitmap) \
    ((bitmap) &= ~(UINT32_C(1) << (priority)))
#define portGET_HIGHEST_PRIORITY(priority, bitmap) do { \
    uint32_t ready_bits = (uint32_t)(bitmap); \
    configASSERT(ready_bits != 0); \
    (priority) = 0; \
    while ((ready_bits >>= 1) != 0) { ++(priority); } \
} while (0)
#endif
