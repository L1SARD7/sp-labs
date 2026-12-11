#include "lab2.h"
#include "mpu6050.h"
#include "ntc.h"
#include "w25q64.h"
#include <stdio.h>

enum { REPORT_PERIOD_MS = 1000, UNUSED_I2C_ADDRESS = 0x69 };

static const char *lid_name(const Lab2 *lab)
{
    return lab->lid.stable_open ? "OPEN" : "CLOSED";
}

static IoStatus measure_ntc(const LabIo *io, uint16_t *raw, int16_t *temperature)
{
    const IoStatus status = io->read_adc(io->context, raw);
    return status == IO_OK ? ntc_convert(*raw, temperature) : status;
}

static void nack_capture(const Lab2 *lab)
{
    const LabIo *io = lab->io;
    uint8_t unused;
    char line[85];
    io->serial_write(io->context, "TRACE bus=I2C case=unused_address addr=0x69\r\n");
    const IoStatus status = io->i2c.read(io->i2c.context, UNUSED_I2C_ADDRESS, MPU6050_WHO_AM_I, &unused, 1);
    (void)snprintf(line, sizeof(line), "ANOMALY bus=I2C addr=0x69 expected=NACK actual=%s\r\n",
                   io_status_name(status));
    io->serial_write(io->context, line);
}

static IoStatus init_mpu_on_gpio(const LabIo *io, uint8_t *id)
{
    char line[60];
    const IoStatus status = io->start_gpio_i2c(io->context);
    (void)snprintf(line, sizeof(line), "I2C transport=GPIO idle=%s\r\n", io_status_name(status));
    io->serial_write(io->context, line);
    return status == IO_OK ? mpu6050_init(&io->i2c, id) : status;
}

static void selftest(Lab2 *lab)
{
    const LabIo *io = lab->io;
    void *ctx = io->context;
    uint8_t id = 0;
    char line[180];
    io->serial_write(ctx, "TRACE mode=SELFTEST\r\n");

    IoStatus mpu_status = lab->i2c_gpio ? init_mpu_on_gpio(io, &id) : mpu6050_init(&io->i2c, &id);
    if (mpu_status != IO_OK && !lab->i2c_gpio) {
        (void)snprintf(line, sizeof(line), "I2C transport=HAL failure=%s retry=GPIO\r\n",
                       io_status_name(mpu_status));
        io->serial_write(ctx, line);
        lab->i2c_gpio = true;
        id = 0;
        mpu_status = init_mpu_on_gpio(io, &id);
    }
    lab->mpu_ready = mpu_status == IO_OK;
    MpuAccel accel = {0};
    if (lab->mpu_ready) {
        io->delay_ms(ctx, 50);
        mpu_status = mpu6050_accel(&io->i2c, &accel);
    }
    (void)snprintf(line, sizeof(line),
                   "SELFTEST mpu=%s id=0x%02X bus=%s x_mg=%ld y_mg=%ld z_mg=%ld norm_mg=%lu\r\n",
                   io_status_name(mpu_status), (unsigned)id, lab->i2c_gpio ? "GPIO" : "HAL",
                   (long)accel.x_mg, (long)accel.y_mg, (long)accel.z_mg, (unsigned long)accel.norm_mg);
    io->serial_write(ctx, line);

    uint16_t raw = 0;
    int16_t temperature = 0;
    const IoStatus ntc_status = measure_ntc(io, &raw, &temperature);
    (void)snprintf(line, sizeof(line), "SELFTEST ntc=%s adc=%u temp_c10=%d lid=%s\r\n",
                   io_status_name(ntc_status), (unsigned)raw, (int)temperature, lid_name(lab));
    io->serial_write(ctx, line);

    FlashCheck flash;
    const IoStatus flash_status = w25q64_selftest(&io->spi, &flash);
    (void)snprintf(line, sizeof(line),
                   "SELFTEST flash=%s jedec=%02X%02X%02X wrote=%u data=%02X%02X%02X%02X\r\n",
                   io_status_name(flash_status), (unsigned)flash.jedec[0], (unsigned)flash.jedec[1],
                   (unsigned)flash.jedec[2], (unsigned)flash.wrote, (unsigned)flash.readback[0],
                   (unsigned)flash.readback[1], (unsigned)flash.readback[2], (unsigned)flash.readback[3]);
    io->serial_write(ctx, line);
}

void lab2_init(Lab2 *lab, const LabIo *io)
{
    *lab = (Lab2){.io = io, .i2c_gpio = io->prefer_gpio_i2c};
    lid_init(&lab->lid, io->lid_is_open(io->context), io->millis(io->context));
    io->set_lid_led(io->context, lab->lid.stable_open);
    io->serial_write(io->context, "BOOT lab=2 rev=2 board=C031C6 baud=115200 commands=t,n\r\n");
    selftest(lab);
    nack_capture(lab);
    lab->last_report = io->millis(io->context);
}

void lab2_step(Lab2 *lab)
{
    const LabIo *io = lab->io;
    void *ctx = io->context;
    const int command = io->read_command(ctx);
    if (command == 't' || command == 'T') {
        selftest(lab);
    } else if (command == 'n' || command == 'N') {
        nack_capture(lab);
    }

    const uint32_t now = io->millis(ctx);
    char line[180];
    if (lid_update(&lab->lid, io->lid_is_open(ctx), now)) {
        io->set_lid_led(ctx, lab->lid.stable_open);
        (void)snprintf(line, sizeof(line), "LID t_ms=%lu state=%s\r\n",
                       (unsigned long)now, lid_name(lab));
        io->serial_write(ctx, line);
    }
    if (now - lab->last_report < REPORT_PERIOD_MS) {
        return;
    }
    lab->last_report = now;

    MpuAccel accel = {0};
    uint16_t raw = 0;
    int16_t temperature = 0;
    const IoStatus mpu_status = lab->mpu_ready ? mpu6050_accel(&io->i2c, &accel) : IO_BUS;
    const IoStatus ntc_status = measure_ntc(io, &raw, &temperature);
    (void)snprintf(line, sizeof(line),
                   "SAMPLE t_ms=%lu mpu=%s x_mg=%ld y_mg=%ld z_mg=%ld norm_mg=%lu ntc=%s adc=%u temp_c10=%d lid=%s\r\n",
                   (unsigned long)now, io_status_name(mpu_status), (long)accel.x_mg,
                   (long)accel.y_mg, (long)accel.z_mg, (unsigned long)accel.norm_mg,
                   io_status_name(ntc_status), (unsigned)raw, (int)temperature, lid_name(lab));
    io->serial_write(ctx, line);
}
