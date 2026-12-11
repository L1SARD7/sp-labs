#include <stdint.h>

extern uint32_t __aeabi_idiv0(uint32_t);

/* A uint64_t C result uses r0/r1: quotient in r0, remainder in r1.
 * No divide or remainder expression here may recurse into this helper. */
uint64_t __aeabi_uidivmod(uint32_t n, uint32_t d) {
    if (!d)
        return __aeabi_idiv0(n ? UINT32_MAX : 0);
    uint32_t q = 0, r;
    if (d == 10U) {
        q = (n >> 1) + (n >> 2);
        q += q >> 4;
        q += q >> 8;
        q += q >> 16;
        q >>= 3;
        r = n - q * 10U;
        if (r >= 10U) {
            ++q;
            r -= 10U;
        }
    } else {
        unsigned shift = 0;
        while (d <= (n >> 1)) {
            d <<= 1;
            ++shift;
        }
        do {
            q <<= 1;
            if (n >= d) {
                n -= d;
                q |= 1U;
            }
            d >>= 1;
        } while (shift--);
        r = n;
    }
    return ((uint64_t)r << 32) | q;
}

/* Quotient-only callers ignore r1. Tail branches preserve their return LR. */
__attribute__((naked)) uint32_t __udivsi3(uint32_t n __attribute__((unused)),
                                      uint32_t d __attribute__((unused))) {
    __asm volatile("b __aeabi_uidivmod");
}
__attribute__((naked)) uint32_t __aeabi_uidiv(uint32_t n __attribute__((unused)),
                                          uint32_t d __attribute__((unused))) {
    __asm volatile("b __aeabi_uidivmod");
}
