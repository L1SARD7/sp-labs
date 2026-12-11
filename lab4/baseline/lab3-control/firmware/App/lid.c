#include "lid.h"

enum { LID_DEBOUNCE_MS = 30 };

void lid_init(LidState *lid, bool open, uint32_t now)
{
    *lid = (LidState){open, open, now};
}

bool lid_update(LidState *lid, bool open, uint32_t now)
{
    if (open != lid->raw_open) {
        lid->raw_open = open;
        lid->changed_at = now;
    }
    if (lid->raw_open == lid->stable_open || now - lid->changed_at < LID_DEBOUNCE_MS) {
        return false;
    }
    lid->stable_open = lid->raw_open;
    return true;
}
