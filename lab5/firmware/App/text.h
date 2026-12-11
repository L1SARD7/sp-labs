#ifndef RECORDER_TEXT_H
#define RECORDER_TEXT_H
#include <stddef.h>
#include <stdint.h>

typedef struct {
    char bytes[192];
    size_t used;
} Text;
void text_start(Text *text, const char *prefix);
/* end points to the terminator slot, with 20 writable bytes before it. */
char *text_decimal(char *end, uint64_t value);
void text_append(Text *text, const char *value);
void text_u64(Text *text, uint64_t value);
void text_i32(Text *text, int32_t value);
void text_key(Text *text, const char *key, uint64_t value);
#endif
