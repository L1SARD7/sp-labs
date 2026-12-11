/* Controlled software restart of the MCU inside one simulator session.
 * This is vector re-entry, not SYSRESETREQ or physical power removal.
 * Stop exception delivery, restore MSP thread mode and enter real startup.
 * The external NOR instance is never recreated by this adapter.
 */
#include "stm32c0xx.h"

_Noreturn __attribute__((naked, noinline, noclone, used, externally_visible))
void lr5_powercut_reset(void) {
    __asm volatile(
        ".syntax unified\n"
        "cpsid i\n"
        "movs r0, #0\n"
        "ldr r1, =0xe000e010\n" /* SysTick CTRL */
        "str r0, [r1]\n"
        "ldr r1, =0xe000e180\n" /* NVIC ICER */
        "mvns r2, r0\n"
        "str r2, [r1]\n"
        "adds r1, #128\n"
        "adds r1, #128\n"      /* NVIC ICPR */
        "str r2, [r1]\n"
        "ldr r1, =0xe000ed04\n" /* SCB ICSR */
        "movs r2, #10\n"
        "lsls r2, r2, #24\n"   /* PENDSTCLR | PENDSVCLR */
        "str r2, [r1]\n"
        "dsb\n"
        "ldr r1, =0x08000000\n"
        "ldr r2, [r1]\n"       /* Initial MSP from the actual vector table */
        "ldr r1, [r1, #4]\n"   /* Actual Reset_Handler, Thumb pointer */
        "msr msp, r2\n"
        "msr control, r0\n"    /* Privileged thread mode, MSP */
        "isb\n"
        "msr psp, r0\n"
        "cpsie i\n"            /* Reset_Handler/HAL needs its normal boot mask */
        "bx r1\n" ::: "memory");
}
