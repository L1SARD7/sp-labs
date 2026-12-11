#ifndef LR2_W25Q64_H
#define LR2_W25Q64_H
#include "transport.h"

#define FLASH_SCRATCH_ADDRESS 0x7FF000UL
enum { FLASH_PATTERN_BYTES = 4 };

typedef struct {
    uint8_t jedec[3];
    uint8_t readback[FLASH_PATTERN_BYTES];
    bool wrote;
} FlashCheck;

IoStatus w25q64_selftest(const SpiBus *bus, FlashCheck *result);

#endif
