#ifndef RECORDER_SNAPSHOT_H
#define RECORDER_SNAPSHOT_H
#include "journal.h"
#include "transport.h"

enum { SNAPSHOT_BYTES = 792, SNAPSHOT_BASE = 0x7FD000, SNAPSHOT_BANK_SIZE = 4096 };
typedef struct {
    uint8_t image[SNAPSHOT_BYTES];
    uint32_t generation;
    uint32_t last_count;
    int active;
} Snapshot;
IoStatus snapshot_scan(Snapshot *snapshot, const SpiBus *bus);
IoStatus snapshot_save(Snapshot *snapshot, const SpiBus *bus, const Journal *journal);
void snapshot_prepare(Snapshot *snapshot, const Journal *journal);
IoStatus snapshot_commit(Snapshot *snapshot, const SpiBus *bus);
#endif
