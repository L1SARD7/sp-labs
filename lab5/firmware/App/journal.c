#include "journal.h"

void put_u32(uint8_t *bytes, uint32_t value) {
    for (unsigned i = 0; i < 4; ++i) {
        bytes[i] = (uint8_t)(value >> (8U * i));
    }
}

uint32_t get_u32(const uint8_t *bytes) {
    return (uint32_t)bytes[0] | (uint32_t)bytes[1] << 8 |
           (uint32_t)bytes[2] << 16 | (uint32_t)bytes[3] << 24;
}

__attribute__((noinline, noclone)) uint32_t crc32_update(uint32_t crc, const uint8_t *data,
                                                     size_t count) {
    static uint32_t const table[4] = {
        0, UINT32_C(0x76dc4190), UINT32_C(0xedb88320), UINT32_C(0x9b64c2b0)
    };
    while (count--) {
        crc ^= *data++;
        for (unsigned pair = 0; pair < 4; ++pair)
            crc = (crc >> 2) ^ table[crc & 3U];
    }
    return crc;
}

uint32_t crc32_bytes(const uint8_t *data, size_t count) {
    return ~crc32_update(UINT32_MAX, data, count);
}

void journal_clear(Journal *journal) { *journal = (Journal){0}; }

const uint8_t *journal_raw(const Journal *journal, unsigned index) {
    const unsigned oldest = (journal->head + JOURNAL_CAPACITY - journal->count) % JOURNAL_CAPACITY;
    return journal->records[(oldest + index) % JOURNAL_CAPACITY];
}

Event journal_append(Journal *journal, uint64_t time_ms, EventKind kind, int32_t value) {
    uint8_t *record = journal->records[journal->head];
    Event event = {++journal->sequence, time_ms, kind, value};
    put_u32(record, event.sequence);
    put_u32(record + 4, (uint32_t)kind);
    put_u32(record + 8, (uint32_t)time_ms);
    put_u32(record + 12, (uint32_t)(time_ms >> 32));
    put_u32(record + 16, (uint32_t)value);
    put_u32(record + 20, crc32_bytes(record, 20));
    journal->head = (uint8_t)((journal->head + 1U) % JOURNAL_CAPACITY);
    if (journal->count < JOURNAL_CAPACITY) {
        ++journal->count;
    }
    return event;
}

bool record_decode(const uint8_t *bytes, Event *event) {
    const uint32_t kind = get_u32(bytes + 4);
    if (get_u32(bytes + 20) != crc32_bytes(bytes, 20) || kind < EVENT_IMPACT ||
        kind > EVENT_SENSOR_RECOVERED) {
        return false;
    }
    *event = (Event){get_u32(bytes), ((uint64_t)get_u32(bytes + 12) << 32) | get_u32(bytes + 8),
                     (EventKind)kind, (int32_t)get_u32(bytes + 16)};
    return true;
}

bool journal_get(const Journal *journal, unsigned index, Event *event) {
    return index < journal->count && record_decode(journal_raw(journal, index), event);
}

const char *event_name(EventKind kind) {
    static const char *const names[] = {"INVALID",  "IMPACT",    "TEMPERATURE",
                                        "LID_OPEN", "MPU_FAULT", "MPU_RECOVERED"};
    return kind >= EVENT_IMPACT && kind <= EVENT_SENSOR_RECOVERED ? names[kind] : names[0];
}
