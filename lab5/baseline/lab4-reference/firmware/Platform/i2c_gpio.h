#ifndef LR2_GPIO_I2C_H
#define LR2_GPIO_I2C_H
#include "transport.h"

IoStatus i2c_gpio_start(void);
IoStatus i2c_gpio_read(uint8_t address, uint8_t reg, uint8_t *bytes, size_t length);
IoStatus i2c_gpio_write(uint8_t address, uint8_t reg, uint8_t value);

#endif
