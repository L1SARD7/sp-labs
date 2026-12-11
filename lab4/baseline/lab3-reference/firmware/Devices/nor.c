#include "nor.h"
#include <string.h>

enum { CHUNK = 32, NOR_TIMEOUT_MS = 600 };

static IoStatus wait_ready(const SpiBus *bus)
{
    const uint32_t start = bus->millis(bus->context);
    do {
        const uint8_t command[] = {0x05, 0};
        uint8_t response[2];
        IoStatus status = bus->exchange(bus->context, command, response, sizeof(command));
        if (status != IO_OK || !(response[1] & 1U)) {
            return status;
        }
        bus->delay_ms(bus->context, 1);
    } while (bus->millis(bus->context) - start < NOR_TIMEOUT_MS);
    return IO_TIMEOUT;
}

static IoStatus enable_write(const SpiBus *bus)
{
    const uint8_t command[] = {0x06};
    uint8_t sink;
    return bus->exchange(bus->context, command, &sink, 1);
}

static void address_command(uint8_t *command, uint8_t opcode, uint32_t address)
{
    command[0] = opcode;
    command[1] = (uint8_t)(address >> 16);
    command[2] = (uint8_t)(address >> 8);
    command[3] = (uint8_t)address;
}

IoStatus nor_read(const SpiBus *bus, uint32_t address, uint8_t *data, size_t size)
{
    while (size) {
        const size_t chunk = size > CHUNK ? CHUNK : size;
        uint8_t command[4 + CHUNK] = {0};
        uint8_t response[sizeof(command)];
        address_command(command, 0x03, address);
        const IoStatus status = bus->exchange(bus->context, command, response, chunk + 4);
        if (status != IO_OK) {
            return status;
        }
        memcpy(data, response + 4, chunk);
        address += chunk;
        data += chunk;
        size -= chunk;
    }
    return IO_OK;
}

IoStatus nor_program(const SpiBus *bus, uint32_t address, const uint8_t *data, size_t size)
{
    while (size) {
        size_t chunk = size > CHUNK ? CHUNK : size;
        const size_t in_page = 256U - (address & 255U);
        if (chunk > in_page) {
            chunk = in_page;
        }
        uint8_t command[4 + CHUNK];
        uint8_t response[sizeof(command)];
        address_command(command, 0x02, address);
        memcpy(command + 4, data, chunk);
        IoStatus status = enable_write(bus);
        if (status == IO_OK) {
            status = bus->exchange(bus->context, command, response, chunk + 4);
        }
        if (status == IO_OK) {
            status = wait_ready(bus);
        }
        if (status != IO_OK) {
            return status;
        }
        address += chunk;
        data += chunk;
        size -= chunk;
    }
    return IO_OK;
}

IoStatus nor_erase_sector(const SpiBus *bus, uint32_t address)
{
    uint8_t command[4], response[4];
    address_command(command, 0x20, address);
    IoStatus status = enable_write(bus);
    if (status == IO_OK) {
        status = bus->exchange(bus->context, command, response, sizeof(command));
    }
    return status == IO_OK ? wait_ready(bus) : status;
}
