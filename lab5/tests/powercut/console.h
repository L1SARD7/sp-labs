/* Keep the reset adapter within 32 KiB by abbreviating only the ready line.
 * Echo, editing and all commands keep their implementation.
 */
#include "app.h"
#define text_start(t, s) text_start((t),                                                \
    (__builtin_constant_p(s) &&                                                        \
     __builtin_strcmp((s), "CONSOLE_READY input_echo=ON backspace=ON\r\n> ") == 0)      \
        ? "CONSOLE_READY\r\n> " : (s))
/* The fixed baud remains in manifest/config; trim its duplicate banner field. */
#define text_append(t, s) text_append((t),                                              \
    (__builtin_constant_p(s) &&                                                        \
     __builtin_strcmp((s), " clock=SysTick64 units=us domain=Wokwi console=115200 "       \
                          "kernel=FreeRTOS-V11.1.0 framework=QP/C-8.1.6\r\n") == 0)    \
        ? " clock=SysTick64 units=us domain=Wokwi "                                     \
          "kernel=FreeRTOS-V11.1.0 framework=QP/C-8.1.6\r\n" : (s))
