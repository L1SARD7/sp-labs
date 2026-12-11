#include <stdint.h>

/* Fixed 64-step restoring division for ARMv6-M. r0/r1 shift from the input
 * numerator into the quotient, r2/r3 retain the remainder, r4/r5 the divisor.
 * The carry out of the remainder's top bit forces subtraction even when its
 * low 64 bits compare below the divisor. No divide helper can recurse here. */
__attribute__((naked)) uint64_t __aeabi_uldivmod(uint64_t n __attribute__((unused)),
                                               uint64_t d __attribute__((unused))) {
    __asm volatile(".syntax unified\n"
                   "push {r4-r6,lr}\n"
                   "mov r4,r2\n"
                   "orrs r4,r3\n"
                   "beq 4f\n"
                   "mov r4,r2\n"
                   "mov r5,r3\n"
                   "movs r2,#0\n"
                   "movs r3,#0\n"
                   "movs r6,#64\n"
                   "1: lsls r0,r0,#1\n"
                   "adcs r1,r1\n"
                   "adcs r2,r2\n"
                   "adcs r3,r3\n"
                   "bcs 2f\n"
                   "cmp r3,r5\n"
                   "bhi 2f\n"
                   "blo 3f\n"
                   "cmp r2,r4\n"
                   "blo 3f\n"
                   "2: subs r2,r2,r4\n"
                   "sbcs r3,r5\n"
                   "adds r0,#1\n"
                   "3: subs r6,#1\n"
                   "bne 1b\n"
                   "pop {r4-r6,pc}\n"
                   /* Preserve the EABI zero-divisor callback: pass zero for
                    * zero numerator, UINT64_MAX for any nonzero numerator. */
                   "4: orrs r0,r1\n"
                   "subs r0,#1\n"
                   "sbcs r0,r0\n"
                   "mvns r0,r0\n"
                   "mov r1,r0\n"
                   "bl __aeabi_ldiv0\n"
                   "movs r2,#0\n"
                   "movs r3,#0\n"
                   "pop {r4-r6,pc}");
}

/* Ordinary C ABI: optional remainder pointer is the fifth argument. */
__attribute__((naked)) uint64_t __udivmoddi4(uint64_t n __attribute__((unused)),
                                           uint64_t d __attribute__((unused)),
                                           uint64_t *r __attribute__((unused))) {
    __asm volatile(".syntax unified\n"
                   "push {r4,lr}\n"
                   "ldr r4,[sp,#8]\n"
                   "bl __aeabi_uldivmod\n"
                   "cmp r4,#0\n"
                   "beq 1f\n"
                   "str r2,[r4]\n"
                   "str r3,[r4,#4]\n"
                   "1: pop {r4,pc}");
}
