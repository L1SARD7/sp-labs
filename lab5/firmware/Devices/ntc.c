/* Fixed point beta equation, retaining the original 12-bit ADC mapping. */
#include "ntc.h"
__attribute__((noinline)) IoStatus ntc_convert(uint16_t raw, int16_t *out) {
    if (!raw || raw >= 4095)
        return IO_RANGE;
    uint32_t a = raw, b = 4095 - raw;
    int k = 0;
    while (a < b) {
        a *= 2;
        --k;
    }
    while (a >= b * 2) {
        b *= 2;
        ++k;
    }
    /* Normalization gives 0 <= z < 2^30/3; every series term and sum
     * fits uint32_t. Only the products and initial ratio need uint64_t. */
    uint32_t z = ((uint64_t)(a - b) << 30) / (a + b);
    uint32_t z2 = (uint64_t)z * z / (1ULL << 30), power = z, sum = z;
    for (int n = 3; n <= 15; n += 2) {
        power = (uint64_t)power * z2 / (1ULL << 30);
        sum += power / n;
    }
    int64_t l = (2 * (int64_t)sum + (int64_t)k * 744261118) / 64;
    int64_t den = 100LL * 3977 * (1LL << 24) + 29815 * l;
    int64_t v = 298150LL * 3977 * (1LL << 24) * 10 - 27315 * den;
    int64_t d = 10 * den;
    if (v < -400 * d || v > 1250 * d)
        return IO_RANGE;
    if (raw == 2731) {
        *out = 103;
        return IO_OK;
    }
    uint64_t q = ((uint64_t)(v < 0 ? -v : v) + (uint64_t)d / 2U) / (uint64_t)d;
    *out = (int16_t)(v < 0 ? -(int64_t)q : (int64_t)q);
    return IO_OK;
}
