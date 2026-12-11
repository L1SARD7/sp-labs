#include "text.h"

void text_append(Text *text, const char *value)
{
    while (*value && text->used + 1U < sizeof(text->bytes)) {
        text->bytes[text->used++] = *value++;
    }
    text->bytes[text->used] = 0;
}

void text_start(Text *text, const char *prefix)
{
    text->used = 0;
    text_append(text, prefix);
}

void text_u64(Text *text, uint64_t value)
{
    char digits[21];
    size_t n = 0;
    do {
        digits[n++] = (char)('0' + value % 10U);
        value /= 10U;
    } while (value);
    while (n && text->used + 1U < sizeof(text->bytes)) {
        text->bytes[text->used++] = digits[--n];
    }
    text->bytes[text->used] = 0;
}

void text_i32(Text *text, int32_t value)
{
    if (value < 0) {
        text_append(text, "-");
    }
    text_u64(text, value < 0 ? (uint32_t)(-(int64_t)value) : (uint32_t)value);
}

void text_key(Text *text, const char *key, uint64_t value)
{
    text_append(text, key);
    text_u64(text, value);
}
