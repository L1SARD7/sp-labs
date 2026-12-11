#include <wokwi-api.h>

enum {
    READ_STATUS = 0x05, WRITE_ENABLE = 0x06, PAGE_PROGRAM = 0x02,
    JEDEC_ID = 0x9F, READ_DATA = 0x03, SCRATCH_ADDRESS = 0x7FF000, SCRATCH_BYTES = 4,
    PROGRAM_TIME_US = 1000
};

typedef struct {
    pin_t cs;
    spi_dev_t spi;
    uint8_t spi_byte;
    uint8_t opcode;
    uint8_t scratch[SCRATCH_BYTES];
    uint8_t pending[SCRATCH_BYTES];
    uint32_t position;
    uint32_t address;
    bool write_enable;
    uint64_t busy_until_ns;
} Flash;

static Flash flash;
static const uint8_t jedec[] = {0xEF, 0x40, 0x17};

static bool is_busy(const Flash *device)
{
    return get_sim_nanos() < device->busy_until_ns;
}

static uint8_t response(const Flash *device)
{
    if (device->opcode == JEDEC_ID && device->position >= 1 && device->position <= sizeof(jedec)) {
        return jedec[device->position - 1];
    }
    if (device->opcode == READ_STATUS) {
        return (is_busy(device) ? 1U : 0U) | (device->write_enable ? 2U : 0U);
    }
    if (device->opcode == READ_DATA && device->position >= 4 &&
        device->address == SCRATCH_ADDRESS && device->position - 4 < SCRATCH_BYTES) {
        return device->scratch[device->position - 4];
    }
    return 0xFF;
}

static void spi_done(void *argument, uint8_t *buffer, uint32_t count)
{
    Flash *device = argument;
    if (count != 1U) {
        return;
    }

    const uint8_t incoming = buffer[0];
    if (device->position == 0U) {
        device->opcode = incoming;
    } else if (device->opcode == READ_DATA || device->opcode == PAGE_PROGRAM) {
        if (device->position < 4U) {
            device->address = (device->address << 8) | incoming;
        } else if (device->opcode == PAGE_PROGRAM && device->position - 4 < SCRATCH_BYTES) {
            device->pending[device->position - 4] = incoming;
        }
    }
    ++device->position;

    if (pin_read(device->cs) == LOW) {
        device->spi_byte = response(device);
        spi_start(device->spi, &device->spi_byte, 1);
    }
}

static void chip_select(void *argument, pin_t pin, uint32_t level)
{
    (void)pin;
    Flash *device = argument;
    if (level == LOW) {
        device->position = 0;
        device->address = 0;
        device->opcode = 0;
        device->spi_byte = 0xFF;
        spi_start(device->spi, &device->spi_byte, 1);
        return;
    }

    spi_stop(device->spi);
    if (is_busy(device)) {
        return;
    }
    if (device->opcode == WRITE_ENABLE && device->position == 1U) {
        device->write_enable = true;
    }
    if (device->opcode == PAGE_PROGRAM && device->write_enable &&
        device->address == SCRATCH_ADDRESS && device->position == 4U + SCRATCH_BYTES) {
        for (unsigned i = 0; i < SCRATCH_BYTES; ++i) {
            device->scratch[i] &= device->pending[i];
        }
        device->write_enable = false;
        device->busy_until_ns = get_sim_nanos() + PROGRAM_TIME_US * 1000U;
    }
}

void chip_init(void)
{
    for (unsigned i = 0; i < SCRATCH_BYTES; ++i) {
        flash.scratch[i] = 0xFF;
    }
    flash.cs = pin_init("CS", INPUT_PULLUP);
    const spi_config_t spi = {
        .user_data = &flash,
        .sck = pin_init("SCK", INPUT),
        .mosi = pin_init("DI", INPUT),
        .miso = pin_init("DO", INPUT),
        .mode = 0,
        .done = spi_done,
    };
    flash.spi = spi_init(&spi);
    const pin_watch_config_t watch = {.user_data = &flash, .edge = BOTH, .pin_change = chip_select};
    pin_watch(flash.cs, &watch);
}
