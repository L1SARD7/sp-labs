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
/* The exact selection input, PRIMASK (bit 8), and raw SHPR3[31:16].
 * A single word survives until the independent Ready-list guard runs. */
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
#define portGET_HIGHEST_PRIORITY(priority, bitmap) do { \
    uint32_t ready_bits = (uint32_t)(bitmap); \
    lr4_ready_observed = lr4_ready_observe(ready_bits); \
    if (ready_bits == 0) rtos_ready_failure(UINT32_C(0xff00)); \
    (priority) = 0; \
    while ((ready_bits >>= 1) != 0) { ++(priority); } \
} while (0)
#endif
