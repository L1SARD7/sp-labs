#ifndef RECORDER_JOURNAL_H
#define RECORDER_JOURNAL_H
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

enum { JOURNAL_CAPACITY = 32, RECORD_BYTES = 24 };
typedef enum {
    EVENT_IMPACT = 1,
    EVENT_TEMPERATURE,
    EVENT_LID,
    EVENT_SENSOR_FAULT,
    EVENT_SENSOR_RECOVERED
} EventKind;
typedef struct {
    uint32_t sequence;
    uint64_t time_ms;
    EventKind kind;
    int32_t value;
} Event;
typedef struct {
    uint8_t records[JOURNAL_CAPACITY][RECORD_BYTES];
    uint32_t sequence;
    uint8_t head;
    uint8_t count;
} Journal;

uint32_t crc32_bytes(const uint8_t *data, size_t count);
uint32_t crc32_update(uint32_t crc, const uint8_t *data, size_t count);
void put_u32(uint8_t *bytes, uint32_t value);
uint32_t get_u32(const uint8_t *bytes);
void journal_clear(Journal *journal);
Event journal_append(Journal *journal, uint64_t time_ms, EventKind kind, int32_t value);
bool journal_get(const Journal *journal, unsigned index, Event *event);
const uint8_t *journal_raw(const Journal *journal, unsigned index);
bool record_decode(const uint8_t *bytes, Event *event);
const char *event_name(EventKind kind);
#endif
