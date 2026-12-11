#ifndef LR2_LAB2_H
#define LR2_LAB2_H
#include "lid.h"

typedef struct {
    const LabIo *io;
    LidState lid;
    uint32_t last_report;
    bool mpu_ready;
    bool i2c_gpio;
} Lab2;

void lab2_init(Lab2 *lab, const LabIo *io);
void lab2_step(Lab2 *lab);

#endif
