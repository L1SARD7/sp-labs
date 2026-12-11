#ifndef RECORDER_NOR_H
#define RECORDER_NOR_H
#include "transport.h"
IoStatus nor_read(const SpiBus *bus, uint32_t address, uint8_t *data, size_t size);
IoStatus nor_program(const SpiBus *bus, uint32_t address, const uint8_t *data, size_t size);
IoStatus nor_erase_sector(const SpiBus *bus, uint32_t address);
#endif
