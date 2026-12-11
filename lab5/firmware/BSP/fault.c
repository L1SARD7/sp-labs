#include "stm32c0xx.h"
#include <stdint.h>

extern void board_emergency_write(char const *);

static void fault_hex(uint32_t value) {
    static char const digits[] = "0123456789abcdef";
    char text[11];
    text[0] = '0';
    text[1] = 'x';
    text[10] = 0;
    for (unsigned i = 0; i < 8; ++i)
        text[9 - i] = digits[(value >> (4U * i)) & 15U];
    board_emergency_write(text);
}

__attribute__((used, externally_visible, noinline, noreturn)) void
bsp_hardfault_report(uint32_t frame, uint32_t exception_return, uint32_t pc, uint32_t lr) {
    __disable_irq();
    NVIC->ICER[0] = UINT32_MAX;
    board_emergency_write("FATAL hardfault pc=");
    fault_hex(pc);
    board_emergency_write(" lr=");
    fault_hex(lr);
    board_emergency_write(" frame=");
    fault_hex(frame);
    board_emergency_write(" exc_return=");
    fault_hex(exception_return);
    board_emergency_write("\r\nEND_FATAL\r\n");
    for (;;)
        __NOP();
}

/* Capture the exception frame before resetting MSP. This also permits a
 * useful UART report if the interrupted task or handler exhausted its stack.
 * No QP/FreeRTOS/formatting call is made from this path. */
__attribute__((naked, used, externally_visible)) void HardFault_Handler(void) {
    __asm volatile(".syntax unified\n"
                   "cpsid i\n"
                   "mov r1, lr\n"
                   "movs r2, #4\n"
                   "tst r1, r2\n"
                   "beq 1f\n"
                   "mrs r0, psp\n"
                   "b 2f\n"
                   "1: mrs r0, msp\n"
                   "2: movs r2, #0\n"
                   "movs r3, #0\n"
                   "ldr r4, =0x20000000\n"
                   "cmp r0, r4\n"
                   "blo 3f\n"
                   "ldr r4, =0x20002fe0\n"
                   "cmp r0, r4\n"
                   "bhi 3f\n"
                   "ldr r2, [r0, #24]\n"
                   "ldr r3, [r0, #20]\n"
                   "3: ldr r4, =_estack\n"
                   "msr msp, r4\n"
                   "ldr r4, =bsp_hardfault_report\n"
                   "bx r4\n" ::
                       : "memory");
}
