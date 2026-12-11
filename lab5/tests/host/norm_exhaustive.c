#include <assert.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include "../../firmware/Devices/mpu6050.c"

static uint64_t cases;
static void check(uint32_t n) {
    uint32_t expected = (uint32_t)(sqrtf((float)n) + 0.5f);
    uint32_t actual = norm_integer(n);
    if (actual != expected) {
        fprintf(stderr, "norm n=%u expected=%u actual=%u\n", n, expected, actual);
        assert(actual == expected);
    }
    ++cases;
}
int main(void) {
    for (uint32_t n = 0; n <= 48000000U; ++n)
        check(n);
    /* Also cover float binades and rounding thresholds outside the product
     * range, throughout the complete uint32 input domain. */
    static const int offsets[] = {-1025,-513,-257,-129,-65,-33,-17,-9,-5,-3,-2,-1,
                                 0,1,2,3,5,9,17,33,65,129,257,513,1025};
    for (uint64_t k = 1; k < 65536; ++k)
        for (unsigned j = 0; j < sizeof(offsets)/sizeof(offsets[0]); ++j) {
            int64_t n = (int64_t)(k*k+k) + offsets[j];
            if (n >= 0 && n <= UINT32_MAX)
                check((uint32_t)n);
        }
    uint32_t state = 0x6130c031;
    for (unsigned i = 0; i < 1000000; ++i) {
        state = state * 1664525U + 1013904223U;
        check(state);
    }
    printf("HOST_NORM_EXHAUSTIVE PASS cases=%llu physical_range=0..48000000\n",
           (unsigned long long)cases);
}
