#ifndef LR2_TRANSPORT_H
#define LR2_TRANSPORT_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

typedef enum {
    IO_OK,
    IO_NACK,
    IO_TIMEOUT,
    IO_BUS,
    IO_BAD_ID,
    IO_RANGE,
    IO_VERIFY
} IoStatus;

typedef struct {
    void *context;
    IoStatus (*read)(void *context, uint8_t address, uint8_t reg, uint8_t *bytes, size_t length);
    IoStatus (*write)(void *context, uint8_t address, uint8_t reg, uint8_t value);
} I2cBus;

typedef struct {
    void *context;
    IoStatus (*exchange)(void *context, const uint8_t *out, uint8_t *in, size_t length);
    uint32_t (*millis)(void *context);
    void (*delay_ms)(void *context, uint32_t ms);
} SpiBus;

typedef struct {
    void *context;
    I2cBus i2c;
    SpiBus spi;
    uint32_t (*millis)(void *context);
    void (*delay_ms)(void *context, uint32_t ms);
    IoStatus (*read_adc)(void *context, uint16_t *raw);
    bool (*lid_is_open)(void *context);
    void (*set_lid_led)(void *context, bool on);
    int (*read_command)(void *context);
    void (*serial_write)(void *context, const char *line);
    IoStatus (*start_gpio_i2c)(void *context);
    bool prefer_gpio_i2c;
} LabIo;

const char *io_status_name(IoStatus status);

#endif
