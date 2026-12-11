#include "mpu6050.h"
static uint32_t isqrt32(uint32_t x) {
    uint32_t r = 0, bit = 1U << 30;
    while (bit > x)
        bit >>= 2;
    while (bit) {
        if (x >= r + bit) {
            x -= r + bit;
            r = (r >> 1) + bit;
        } else
            r >>= 1;
        bit >>= 2;
    }
    return r;
}
static uint32_t norm_integer(uint32_t n) {
    if (!n)
        return 0;
    unsigned e = 31U - __builtin_clz(n), shift = e > 23 ? e - 23 : 0;
    uint64_t f = n;
    if (shift) {
        uint32_t mask = (1U << shift) - 1, half = 1U << (shift - 1), lo = n & mask;
        f = (uint64_t)(n >> shift) + (lo > half || (lo == half && ((n >> shift) & 1U)));
        f <<= shift;
    }
    uint32_t root = f >> 32 ? 65536U : isqrt32((uint32_t)f);
    unsigned frac = 23U - (31U - __builtin_clz(root));
    /* sqrtf(f) rounds up to root+0.5 at the preceding float midpoint.
     * That half-integer has an even significand: include the tie exactly.
     * Compare its square in Q(2*frac+2), without a second 64-bit sqrt. */
    uint64_t threshold = (((uint64_t)root * 2U + 1U) << frac) - 1U;
    return root + ((f << (2U * frac + 2U)) >= threshold * threshold);
}

enum {
    MPU_POWER_MANAGEMENT = 0x6B,
    MPU_ACCEL_CONFIG = 0x1C,
    MPU_ACCEL_XOUT = 0x3B,
    MPU_SCALE = 16384
};

IoStatus mpu6050_init(const I2cBus *bus, uint8_t *id) {
    *id = 0;
    IoStatus status = bus->read(bus->context, MPU6050_ADDRESS, MPU6050_WHO_AM_I, id, 1);
    if (status != IO_OK) {
        return status;
    }
    if (*id != MPU6050_ADDRESS) {
        return IO_BAD_ID;
    }

    // SLEEP=0, внутрішній генератор. Діапазон акселерометра ±2 g.
    status = bus->write(bus->context, MPU6050_ADDRESS, MPU_POWER_MANAGEMENT, 0x00);
    if (status != IO_OK) {
        return status;
    }
    return bus->write(bus->context, MPU6050_ADDRESS, MPU_ACCEL_CONFIG, 0x00);
}

static int32_t axis_mg(const uint8_t bytes[2], int32_t scale) {
    const uint16_t word = ((uint16_t)bytes[0] << 8) | bytes[1];
    const int32_t raw = word < 0x8000U ? word : (int32_t)word - 65536;
    const int32_t scaled = raw * 1000;
    return (scaled + (scaled < 0 ? -scale / 2 : scale / 2)) / scale;
}

static MpuAccel decode(const uint8_t bytes[6], int32_t scale) {
    MpuAccel value = {axis_mg(bytes, scale), axis_mg(bytes + 2, scale), axis_mg(bytes + 4, scale),
                      0};
    const int32_t square =
        value.x_mg * value.x_mg + value.y_mg * value.y_mg + value.z_mg * value.z_mg;
    value.norm_mg = norm_integer((uint32_t)square);
    return value;
}

MpuAccel mpu6050_decode_accel(const uint8_t bytes[6]) { return decode(bytes, MPU_SCALE); }

MpuAccel mpu6050_decode_accel_4g(const uint8_t bytes[6]) { return decode(bytes, MPU_SCALE / 2); }

IoStatus mpu6050_accel(const I2cBus *bus, MpuAccel *accel) {
    uint8_t bytes[6];
    const IoStatus status =
        bus->read(bus->context, MPU6050_ADDRESS, MPU_ACCEL_XOUT, bytes, sizeof(bytes));
    if (status == IO_OK) {
        *accel = mpu6050_decode_accel(bytes);
    }
    return status;
}

IoStatus mpu6050_accel_4g(const I2cBus *bus, MpuAccel *accel) {
    uint8_t bytes[6];
    const IoStatus status =
        bus->read(bus->context, MPU6050_ADDRESS, MPU_ACCEL_XOUT, bytes, sizeof(bytes));
    if (status == IO_OK) {
        *accel = mpu6050_decode_accel_4g(bytes);
    }
    return status;
}
