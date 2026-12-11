#ifndef LR2_MPU6050_H
#define LR2_MPU6050_H
#include "transport.h"

enum { MPU6050_ADDRESS = 0x68, MPU6050_WHO_AM_I = 0x75 };

typedef struct {
    int32_t x_mg;
    int32_t y_mg;
    int32_t z_mg;
    uint32_t norm_mg;
} MpuAccel;

IoStatus mpu6050_init(const I2cBus *bus, uint8_t *id);
IoStatus mpu6050_accel(const I2cBus *bus, MpuAccel *accel);
MpuAccel mpu6050_decode_accel(const uint8_t bytes[6]);
MpuAccel mpu6050_decode_accel_4g(const uint8_t bytes[6]);
IoStatus mpu6050_accel_4g(const I2cBus *bus, MpuAccel *accel);

#endif
