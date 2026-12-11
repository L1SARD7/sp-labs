/* Wokwi STM32C031 compatibility for the measured PRIMASK discrepancy.
 * Keep the upstream kernel/port files intact; interpose the mask operations.
 * Hardware SysTick obeyed PRIMASK in the isolated test. External IRQs and
 * software PendSV did not, so also gate NVIC and defer unsafe PendSV entry.
 */
#ifndef LR4_HOST
#include "FreeRTOS.h"
#include "rtos_app.h"
#include "stm32c0xx_hal.h"

enum { MASK_SHIFT=31 };
#define IRQ_BITS UINT32_C(0x3fffffff)
#define BOOT_NESTING UINT32_C(0xaaaaaaaa)
/* Same pre-scheduler sentinel as the ARM_CM0 port. Enter/Exit interposition
 * owns this count; the upstream private count is initialized by its startup
 * and never used by a wrapped task critical section. */
volatile uint32_t lr4_port_nesting __attribute__((used,externally_visible))=BOOT_NESTING;
volatile uint32_t lr4_pendsv_deferred __attribute__((used,externally_visible));
static uint32_t held_irqs;

uint32_t rtos_lock(void) {
    const uint32_t mask=__get_PRIMASK();
    /* Profiling/clock readers nest inside the scheduler's already gated
     * section. Rewriting NVIC/PRIMASK for each reader unnecessarily extends
     * that section and delays a one-byte UART receiver. */
    if(mask && !(NVIC->ISER[0]&IRQ_BITS)) return UINT32_C(0x80000000);
    __disable_irq();
    const uint32_t enabled=NVIC->ISER[0]&IRQ_BITS;
    NVIC->ICER[0]=enabled;
    __DSB();__ISB();
    return enabled|(mask<<MASK_SHIFT);
}
void rtos_unlock(uint32_t state) {
    /* All protected writes are complete before a configurable IRQ can run.
     * Pending UART data is retained by the peripheral/NVIC while gated. */
    __DMB();
    if(state==UINT32_C(0x80000000)) return;
    NVIC->ISER[0]=state&IRQ_BITS;
    __set_PRIMASK(state>>MASK_SHIFT);
    __DSB();__ISB();
    if(!(state>>MASK_SHIFT) && !lr4_port_nesting && lr4_pendsv_deferred) {
        lr4_pendsv_deferred=0;
        SCB->ICSR=SCB_ICSR_PENDSVSET_Msk;
        __DSB();__ISB();
    }
}
/* The token is opaque to the kernel, which passes it back unchanged. Its
 * high bit is prior PRIMASK; low bits preserve enabled external IRQs. */
uint32_t __wrap_ulSetInterruptMask(void) { return rtos_lock(); }
void __wrap_vClearInterruptMask(uint32_t state) { rtos_unlock(state); }
void __wrap_vPortEnterCritical(void) {
    held_irqs|=rtos_lock()&IRQ_BITS;
    ++lr4_port_nesting;
    __DMB();
    /* Before the first task, SysTick only maintains HAL/SysTick64. Let that
     * clock advance during task creation; NVIC is gated and the nonzero boot
     * sentinel still defers PendSV. No kernel tick runs until started=true. */
    if(lr4_port_nesting&UINT32_C(0x80000000)) __enable_irq();
}
void __wrap_vPortExitCritical(void) {
    configASSERT(lr4_port_nesting);
    if(--lr4_port_nesting==0) {
        const uint32_t enabled=held_irqs;
        held_irqs=0;
        rtos_unlock(enabled);
    }
}
void rtos_mask_start(void) {
    /* Called once from the initialized first task, after SVC restored PSP.
     * Keep external IRQs and early PendSV away from bootstrap list updates. */
    (void)rtos_lock();
    configASSERT(lr4_port_nesting==BOOT_NESTING);
    const uint32_t enabled=held_irqs;
    held_irqs=0;
    lr4_port_nesting=0;
    rtos_unlock(enabled);
}
extern void __real_vTaskSwitchContext(void);
void __wrap_vTaskSwitchContext(void) {
    /* The stock PendSV's CPSID already protects the core tick; NVIC gating
     * additionally protects scheduler lists and the profiling callbacks. */
    const uint32_t state=rtos_lock();
    __real_vTaskSwitchContext();
    rtos_unlock(state);
}
__attribute__((naked)) void __wrap_PendSV_Handler(void) {
    __asm volatile(
        ".syntax unified\n"
        "mrs r0,primask\n"
        "cmp r0,#0\n"
        "bne 1f\n"
        "ldr r0,=lr4_port_nesting\n"
        "ldr r0,[r0]\n"
        "cmp r0,#0\n"
        "bne 1f\n"
        "ldr r0,=__real_PendSV_Handler\n"
        "bx r0\n"
        "1:\n"
        "ldr r0,=lr4_pendsv_deferred\n"
        "movs r1,#1\n"
        "str r1,[r0]\n"
        "bx lr\n" ::: "memory");
}
#endif
