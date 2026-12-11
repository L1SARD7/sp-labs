#include "lab2.h"
#include "lid.h"
#include "mpu6050.h"
#include "ntc.h"
#include "w25q64.h"

#include <assert.h>
#include <stdio.h>
#include <string.h>

static const uint8_t standard_gravity[6] = {0, 0, 0, 0, 0x40, 0};
static const uint8_t expected_pattern[4] = {'L', 'R', '2', 0xA5};

typedef struct {
    uint32_t time;
    uint8_t imu_id;
    IoStatus imu_read_status;
    IoStatus imu_write_status;
    IoStatus imu_accel_status;
    uint8_t register_sequence[12];
    unsigned register_count;
    uint8_t flash_jedec[3];
    uint8_t scratch[4];
    uint8_t commands[48];
    unsigned command_count;
    unsigned flash_fail_at;
    bool wel;
    bool deny_wel;
    bool stuck_busy;
    bool saw_program;
    bool corrupt_program;
    unsigned busy_reads;
    uint16_t adc;
    IoStatus adc_status;
    bool open;
    bool led_on;
    IoStatus gpio_start_status;
    unsigned gpio_starts;
    int command;
    char console[4096];
} Fake;

static Fake fixture(void)
{
    return (Fake){
        .imu_id = 0x68, .flash_jedec = {0xEF, 0x40, 0x17},
        .scratch = {0xFF, 0xFF, 0xFF, 0xFF}, .adc = 2048, .command = -1
    };
}

static IoStatus fake_i2c_read(void *context, uint8_t address, uint8_t reg,
                              uint8_t *bytes, size_t length)
{
    Fake *f = context;
    assert(address == 0x68 || address == 0x69);
    if (f->gpio_starts && f->gpio_start_status != IO_OK) {
        return f->gpio_start_status;
    }
    if (address == 0x69) {
        return IO_NACK;
    }
    assert(f->register_count < sizeof(f->register_sequence));
    f->register_sequence[f->register_count++] = reg;
    if (reg == 0x75) {
        assert(length == 1);
        bytes[0] = f->imu_id;
        return f->imu_read_status;
    }
    assert(reg == 0x3B && length == sizeof(standard_gravity));
    memcpy(bytes, standard_gravity, length);
    return f->imu_accel_status;
}

static IoStatus fake_i2c_write(void *context, uint8_t address, uint8_t reg, uint8_t value)
{
    Fake *f = context;
    assert(address == 0x68 && value == 0 && (reg == 0x6B || reg == 0x1C));
    assert(f->register_count < sizeof(f->register_sequence));
    f->register_sequence[f->register_count++] = reg;
    return f->imu_write_status;
}

static uint32_t fake_millis(void *context)
{
    return ((Fake *)context)->time;
}

static void fake_delay(void *context, uint32_t ms)
{
    ((Fake *)context)->time += ms;
}

static void verify_address(const uint8_t *tx)
{
    assert(tx[1] == 0x7F && tx[2] == 0xF0 && tx[3] == 0x00);
}

static IoStatus fake_spi(void *context, const uint8_t *tx, uint8_t *rx, size_t length)
{
    Fake *f = context;
    assert(f->command_count < sizeof(f->commands));
    f->commands[f->command_count++] = tx[0];
    if (f->flash_fail_at == f->command_count) {
        return IO_TIMEOUT;
    }
    memset(rx, 0, length);
    switch (tx[0]) {
    case 0x9F:
        assert(length == 4);
        memcpy(rx + 1, f->flash_jedec, 3);
        break;
    case 0x03:
        assert(length == 8);
        verify_address(tx);
        memcpy(rx + 4, f->scratch, 4);
        break;
    case 0x06:
        assert(length == 1);
        f->wel = !f->deny_wel;
        break;
    case 0x05:
        assert(length == 2);
        rx[1] = (f->wel ? 2U : 0U) | (f->busy_reads || (f->saw_program && f->stuck_busy) ? 1U : 0U);
        if (f->busy_reads > 0U) {
            --f->busy_reads;
        }
        break;
    case 0x02:
        assert(length == 8 && f->wel);
        verify_address(tx);
        assert(memcmp(tx + 4, expected_pattern, sizeof(expected_pattern)) == 0);
        f->saw_program = true;
        f->wel = false;
        f->busy_reads = 1;
        if (!f->corrupt_program) {
            memcpy(f->scratch, tx + 4, 4);
        }
        break;
    default:
        assert(!"Unexpected flash opcode");
    }
    return IO_OK;
}

static IoStatus fake_adc(void *context, uint16_t *raw)
{
    const Fake *f = context;
    *raw = f->adc;
    return f->adc_status;
}

static bool fake_lid(void *context)
{
    return ((Fake *)context)->open;
}

static void fake_led(void *context, bool on)
{
    ((Fake *)context)->led_on = on;
}

static int fake_command(void *context)
{
    Fake *f = context;
    const int command = f->command;
    f->command = -1;
    return command;
}

static void fake_log(void *context, const char *line)
{
    Fake *f = context;
    const size_t length = strlen(f->console);
    assert(length + strlen(line) < sizeof(f->console));
    strcpy(f->console + length, line);
}

static IoStatus fake_start_gpio(void *context)
{
    Fake *f = context;
    ++f->gpio_starts;
    if (f->gpio_start_status == IO_OK) {
        f->imu_read_status = IO_OK;
    }
    return f->gpio_start_status;
}

static LabIo lab_api(Fake *f)
{
    return (LabIo){
        .context = f, .i2c = {f, fake_i2c_read, fake_i2c_write},
        .spi = {f, fake_spi, fake_millis, fake_delay}, .millis = fake_millis, .delay_ms = fake_delay,
        .read_adc = fake_adc, .lid_is_open = fake_lid, .set_lid_led = fake_led,
        .read_command = fake_command, .serial_write = fake_log, .start_gpio_i2c = fake_start_gpio,
    };
}

static void test_mpu(void)
{
    Fake fake = fixture();
    const I2cBus bus = lab_api(&fake).i2c;
    uint8_t id;
    MpuAccel accel;
    assert(mpu6050_init(&bus, &id) == IO_OK && id == 0x68);
    assert(mpu6050_accel(&bus, &accel) == IO_OK && accel.norm_mg == 1000);
    const uint8_t order[] = {0x75, 0x6B, 0x1C, 0x3B};
    assert(fake.register_count == sizeof(order));
    assert(memcmp(fake.register_sequence, order, sizeof(order)) == 0);

    const uint8_t signed_example[] = {0xC0, 0x00, 0x20, 0x00, 0x00, 0x10};
    accel = mpu6050_decode_accel(signed_example);
    assert(accel.x_mg == -1000 && accel.y_mg == 500 && accel.z_mg == 1 && accel.norm_mg == 1118);
    fake.imu_id = 0;
    assert(mpu6050_init(&bus, &id) == IO_BAD_ID);
    fake.imu_read_status = IO_NACK;
    assert(mpu6050_init(&bus, &id) == IO_NACK);
    fake.imu_read_status = IO_TIMEOUT;
    assert(mpu6050_init(&bus, &id) == IO_TIMEOUT);
    fake.imu_read_status = IO_OK;
    fake.imu_id = 0x68;
    fake.imu_write_status = IO_TIMEOUT;
    assert(mpu6050_init(&bus, &id) == IO_TIMEOUT);
    fake.imu_accel_status = IO_NACK;
    assert(mpu6050_accel(&bus, &accel) == IO_NACK && accel.x_mg == -1000);
}

static void test_ntc(void)
{
    int16_t temperature = 0;
    assert(ntc_convert(2048, &temperature) == IO_OK && temperature == 250);
    /* Nominal Vishay resistance at 35 C, 0 C, and -10 C through a 10 kOhm divider. */
    assert(ntc_convert(1618, &temperature) == IO_OK && temperature >= 347 && temperature <= 353);
    assert(ntc_convert(3133, &temperature) == IO_OK && temperature >= -10 && temperature <= 10);
    assert(ntc_convert(3465, &temperature) == IO_OK && temperature >= -115 && temperature <= -85);
    assert(ntc_convert(0, &temperature) == IO_RANGE && ntc_convert(4095, &temperature) == IO_RANGE);
    assert(ntc_convert(3, &temperature) == IO_RANGE);
    assert(ntc_convert(4090, &temperature) == IO_RANGE);
}

static void test_lid(void)
{
    LidState lid;
    lid_init(&lid, false, 0);
    assert(!lid_update(&lid, true, 10));
    assert(!lid_update(&lid, false, 20));
    assert(!lid_update(&lid, true, 25));
    assert(!lid_update(&lid, true, 54));
    assert(lid_update(&lid, true, 55) && lid.stable_open);
    assert(!lid_update(&lid, true, 80));
    assert(!lid_update(&lid, false, UINT32_MAX - 10));
    assert(lid_update(&lid, false, 19) && !lid.stable_open);
}

static void test_flash(void)
{
    Fake fake = fixture();
    const SpiBus spi = lab_api(&fake).spi;
    FlashCheck result;
    assert(w25q64_selftest(&spi, &result) == IO_OK && result.wrote);
    const uint8_t expected[] = {0x9F, 0x03, 0x06, 0x05, 0x02, 0x05, 0x05, 0x03};
    assert(fake.command_count == sizeof(expected));
    assert(memcmp(fake.commands, expected, sizeof(expected)) == 0);
    assert(memcmp(result.readback, expected_pattern, sizeof(expected_pattern)) == 0);

    fake.command_count = 0;
    assert(w25q64_selftest(&spi, &result) == IO_OK && !result.wrote && fake.command_count == 2);
    fake = fixture();
    fake.scratch[1] = 0x00;
    assert(w25q64_selftest(&spi, &result) == IO_VERIFY && fake.command_count == 2);
    fake = fixture();
    fake.flash_jedec[2] = 0x18;
    assert(w25q64_selftest(&spi, &result) == IO_BAD_ID && fake.command_count == 1);
    fake = fixture();
    fake.deny_wel = true;
    assert(w25q64_selftest(&spi, &result) == IO_VERIFY && !result.wrote);
    fake = fixture();
    fake.stuck_busy = true;
    assert(w25q64_selftest(&spi, &result) == IO_TIMEOUT && result.wrote);
    fake = fixture();
    fake.corrupt_program = true;
    assert(w25q64_selftest(&spi, &result) == IO_VERIFY && result.wrote);
    for (unsigned call = 1; call <= sizeof(expected); ++call) {
        fake = fixture();
        fake.flash_fail_at = call;
        assert(w25q64_selftest(&spi, &result) == IO_TIMEOUT);
    }
}

static void test_lab(void)
{
    Fake fake = fixture();
    LabIo io = lab_api(&fake);
    Lab2 lab;
    lab2_init(&lab, &io);
    assert(lab.mpu_ready && !lab.i2c_gpio);
    assert(strstr(fake.console, "SELFTEST mpu=OK id=0x68 bus=HAL"));
    assert(strstr(fake.console, "SELFTEST ntc=OK adc=2048 temp_c10=250 lid=CLOSED"));
    assert(strstr(fake.console, "SELFTEST flash=OK jedec=EF4017 wrote=1 data=4C5232A5"));
    assert(strstr(fake.console, "ANOMALY bus=I2C addr=0x69 expected=NACK actual=NACK"));
    fake.open = true;
    lab2_step(&lab);
    fake.time += 30;
    lab2_step(&lab);
    assert(fake.led_on && strstr(fake.console, "state=OPEN"));
    fake.time += 1000;
    lab2_step(&lab);
    assert(strstr(fake.console, "SAMPLE t_ms="));
    fake.command = 'N';
    lab2_step(&lab);
    fake.command = 't';
    lab2_step(&lab);
    assert(strstr(fake.console, "jedec=EF4017 wrote=0"));

    fake = fixture();
    fake.imu_read_status = IO_TIMEOUT;
    lab2_init(&lab, &io);
    assert(lab.mpu_ready && lab.i2c_gpio && fake.gpio_starts == 1);
    assert(strstr(fake.console, "I2C transport=HAL failure=TIMEOUT retry=GPIO"));
    assert(strstr(fake.console, "I2C transport=GPIO idle=OK"));

    fake = fixture();
    io.prefer_gpio_i2c = true;
    fake.imu_read_status = IO_TIMEOUT;
    lab2_init(&lab, &io);
    assert(lab.mpu_ready && lab.i2c_gpio && fake.gpio_starts == 1 && fake.register_count == 4);
    assert(strstr(fake.console, "SELFTEST mpu=OK id=0x68 bus=GPIO"));

    fake = fixture();
    fake.gpio_start_status = IO_TIMEOUT;
    fake.adc_status = IO_TIMEOUT;
    lab2_init(&lab, &io);
    assert(!lab.mpu_ready && lab.i2c_gpio && fake.gpio_starts == 1 && fake.register_count == 0);
    assert(strstr(fake.console, "I2C transport=GPIO idle=TIMEOUT"));
    assert(strstr(fake.console, "SELFTEST mpu=TIMEOUT id=0x00 bus=GPIO"));
    assert(strstr(fake.console, "ANOMALY bus=I2C addr=0x69 expected=NACK actual=TIMEOUT"));
    fake.time += 1000;
    lab2_step(&lab);
    assert(strstr(fake.console, "ntc=TIMEOUT"));
    fake.gpio_start_status = IO_OK;
    fake.command = 't';
    lab2_step(&lab);
    assert(lab.mpu_ready && fake.gpio_starts == 2);
}

static void test_trace_vector(const char *path)
{
    FILE *file = fopen(path, "r");
    assert(file != NULL);
    unsigned bytes[6], norm;
    int x, y, z;
    const int count = fscanf(file, "%x %x %x %x %x %x %d %d %d %u",
                             &bytes[0], &bytes[1], &bytes[2], &bytes[3], &bytes[4], &bytes[5],
                             &x, &y, &z, &norm);
    fclose(file);
    assert(count == 10);
    uint8_t raw[6];
    for (size_t i = 0; i < sizeof(raw); ++i) {
        assert(bytes[i] <= 255U);
        raw[i] = (uint8_t)bytes[i];
    }
    const MpuAccel accel = mpu6050_decode_accel(raw);
    assert(accel.x_mg == x && accel.y_mg == y && accel.z_mg == z && accel.norm_mg == norm);
    printf("Trace vector: PASS (%s)\n", path);
}

int main(int argc, char **argv)
{
    test_mpu();
    test_ntc();
    test_lid();
    test_flash();
    test_lab();
    assert(strcmp(io_status_name((IoStatus)99), "UNKNOWN") == 0);
    if (argc == 2) {
        test_trace_vector(argv[1]);
    }
    puts("Host tests: 5 suites PASS (MPU-6050, NTC, lid, SPI NOR, application)");
    return 0;
}
