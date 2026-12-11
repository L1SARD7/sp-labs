#include "snapshot.h"
#include "nor.h"
#include <string.h>
#ifdef LAB4_RTOS
#include "rtos_app.h"
#endif

enum { IMAGE_CRC_OFFSET = 784, IMAGE_COMMIT_OFFSET = 788 };
static const uint32_t magic = 0x33474F4C;
static const uint32_t committed = 0xA53CC35A;

static bool valid(const uint8_t *image)
{
    if (get_u32(image) != magic || get_u32(image + 8) > JOURNAL_CAPACITY ||
        get_u32(image + IMAGE_COMMIT_OFFSET) != committed ||
        get_u32(image + IMAGE_CRC_OFFSET) != crc32_bytes(image, IMAGE_CRC_OFFSET)) {
        return false;
    }
    Event event;
    for (uint32_t i = 0; i < get_u32(image + 8); ++i) {
        if (!record_decode(image + 16U + i * RECORD_BYTES, &event)) {
            return false;
        }
    }
    return true;
}

IoStatus snapshot_scan(Snapshot *snapshot, const SpiBus *bus)
{
    snapshot->active = -1;
    snapshot->generation = snapshot->last_count = 0;
    for (unsigned bank = 0; bank < 2; ++bank) {
        IoStatus status = nor_read(bus, SNAPSHOT_BASE + bank * SNAPSHOT_BANK_SIZE,
                                   snapshot->image, SNAPSHOT_BYTES);
        if (status != IO_OK) {
            return status;
        }
        const uint32_t generation = get_u32(snapshot->image + 4);
        if (valid(snapshot->image) && (snapshot->active < 0 || (int32_t)(generation - snapshot->generation) > 0)) {
            snapshot->active = (int)bank;
            snapshot->generation = generation;
            snapshot->last_count = get_u32(snapshot->image + 8);
        }
    }
    return IO_OK;
}

void snapshot_prepare(Snapshot *snapshot, const Journal *journal)
{
    uint8_t *image = snapshot->image;
    memset(image, 0xFF, SNAPSHOT_BYTES);
#ifdef LAB4_RTOS
    const uint32_t mask=rtos_lock();
#endif
    put_u32(image, magic);
    put_u32(image + 4, snapshot->generation + 1U);
    put_u32(image + 8, journal->count);
    put_u32(image + 12, journal->sequence);
    for (unsigned i = 0; i < journal->count; ++i) {
        memcpy(image + 16 + i * RECORD_BYTES, journal_raw(journal, i), RECORD_BYTES);
    }
#ifdef LAB4_RTOS
    rtos_unlock(mask);
#endif
    put_u32(image + IMAGE_CRC_OFFSET, crc32_bytes(image, IMAGE_CRC_OFFSET));
}

IoStatus snapshot_commit(Snapshot *snapshot, const SpiBus *bus)
{
    const unsigned bank = snapshot->active == 0 ? 1U : 0U;
    const uint32_t address = SNAPSHOT_BASE + bank * SNAPSHOT_BANK_SIZE;
    uint8_t *image = snapshot->image;
    IoStatus status = nor_erase_sector(bus, address);
    if (status == IO_OK) {
        status = nor_program(bus, address, image, IMAGE_COMMIT_OFFSET);
    }
    if (status != IO_OK) {
        return status;
    }
    put_u32(image + IMAGE_COMMIT_OFFSET, committed);
    status = nor_program(bus, address + IMAGE_COMMIT_OFFSET, image + IMAGE_COMMIT_OFFSET, 4);
    if (status == IO_OK) {
        status = nor_read(bus, address, image, SNAPSHOT_BYTES);
    }
    if (status == IO_OK && !valid(image)) {
        status = IO_VERIFY;
    }
    if (status == IO_OK) {
        snapshot->active = (int)bank;
        snapshot->generation = get_u32(image + 4);
        snapshot->last_count = get_u32(image + 8);
    }
    return status;
}

IoStatus snapshot_save(Snapshot *snapshot, const SpiBus *bus, const Journal *journal)
{
    snapshot_prepare(snapshot, journal);
    return snapshot_commit(snapshot, bus);
}
