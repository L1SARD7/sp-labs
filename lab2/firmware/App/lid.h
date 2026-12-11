#ifndef LR2_LID_H
#define LR2_LID_H
#include "transport.h"

typedef struct {
    bool raw_open;
    bool stable_open;
    uint32_t changed_at;
} LidState;

void lid_init(LidState *lid, bool open, uint32_t now);
bool lid_update(LidState *lid, bool open, uint32_t now);

#endif
