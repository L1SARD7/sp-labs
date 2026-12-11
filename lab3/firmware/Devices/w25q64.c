#include "w25q64.h"
#include <string.h>

enum {
    JEDEC_ID = 0x9F, READ_DATA = 0x03, WRITE_ENABLE = 0x06, PAGE_PROGRAM = 0x02,
    READ_STATUS = 0x05, STATUS_BUSY = 0x01, STATUS_WEL = 0x02, PROGRAM_TIMEOUT_MS = 20
};

static const uint8_t expected_jedec[3] = {0xEF, 0x40, 0x17};
static const uint8_t data_pattern[FLASH_PATTERN_BYTES] = {'L', 'R', '2', 0xA5};
static const uint8_t erased[FLASH_PATTERN_BYTES] = {0xFF, 0xFF, 0xFF, 0xFF};

static IoStatus read_scratch(const SpiBus *bus, uint8_t bytes[FLASH_PATTERN_BYTES])
{
    const uint8_t tx[4 + FLASH_PATTERN_BYTES] = {
        READ_DATA, FLASH_SCRATCH_ADDRESS >> 16, (FLASH_SCRATCH_ADDRESS >> 8) & 255U,
        FLASH_SCRATCH_ADDRESS & 255U
    };
    uint8_t rx[sizeof(tx)];
    const IoStatus status = bus->exchange(bus->context, tx, rx, sizeof(tx));
    if (status == IO_OK) {
        memcpy(bytes, rx + 4, FLASH_PATTERN_BYTES);
    }
    return status;
}

static IoStatus read_status(const SpiBus *bus, uint8_t *reg)
{
    const uint8_t tx[2] = {READ_STATUS, 0};
    uint8_t rx[sizeof(tx)];
    const IoStatus status = bus->exchange(bus->context, tx, rx, sizeof(tx));
    if (status == IO_OK) {
        *reg = rx[1];
    }
    return status;
}

static IoStatus wait_idle(const SpiBus *bus)
{
    const uint32_t start = bus->millis(bus->context);
    do {
        uint8_t reg;
        const IoStatus status = read_status(bus, &reg);
        if (status != IO_OK || (reg & STATUS_BUSY) == 0U) {
            return status;
        }
        bus->delay_ms(bus->context, 1);
    } while (bus->millis(bus->context) - start < PROGRAM_TIMEOUT_MS);
    return IO_TIMEOUT;
}

IoStatus w25q64_selftest(const SpiBus *bus, FlashCheck *result)
{
    *result = (FlashCheck){0};
    const uint8_t identify[4] = {JEDEC_ID, 0, 0, 0};
    uint8_t identity[sizeof(identify)];
    IoStatus status = bus->exchange(bus->context, identify, identity, sizeof(identify));
    if (status != IO_OK) {
        return status;
    }
    memcpy(result->jedec, identity + 1, sizeof(result->jedec));
    if (memcmp(result->jedec, expected_jedec, sizeof(expected_jedec)) != 0) {
        return IO_BAD_ID;
    }

    status = read_scratch(bus, result->readback);
    if (status != IO_OK || memcmp(result->readback, data_pattern, sizeof(data_pattern)) == 0) {
        return status;
    }
    if (memcmp(result->readback, erased, sizeof(erased)) != 0) {
        return IO_VERIFY;
    }

    const uint8_t enable[] = {WRITE_ENABLE};
    uint8_t sink[4 + FLASH_PATTERN_BYTES];
    status = bus->exchange(bus->context, enable, sink, sizeof(enable));
    if (status != IO_OK) {
        return status;
    }
    uint8_t status_register;
    status = read_status(bus, &status_register);
    if (status != IO_OK) {
        return status;
    }
    if ((status_register & STATUS_WEL) == 0U) {
        return IO_VERIFY;
    }

    uint8_t page[4 + FLASH_PATTERN_BYTES] = {
        PAGE_PROGRAM, FLASH_SCRATCH_ADDRESS >> 16, (FLASH_SCRATCH_ADDRESS >> 8) & 255U,
        FLASH_SCRATCH_ADDRESS & 255U
    };
    memcpy(page + 4, data_pattern, sizeof(data_pattern));
    status = bus->exchange(bus->context, page, sink, sizeof(page));
    if (status != IO_OK) {
        return status;
    }
    result->wrote = true;

    status = wait_idle(bus);
    if (status != IO_OK) {
        return status;
    }
    status = read_scratch(bus, result->readback);
    if (status != IO_OK) {
        return status;
    }
    return memcmp(result->readback, data_pattern, sizeof(data_pattern)) == 0 ? IO_OK : IO_VERIFY;
}
