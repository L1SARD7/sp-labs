#include "text.h"

void text_append(Text *text, const char *value) {
    while (*value && text->used + 1U < sizeof(text->bytes)) {
        text->bytes[text->used++] = *value++;
    }
    text->bytes[text->used] = 0;
}

void text_start(Text *text, const char *prefix) {
    text->used = 0;
    text_append(text, prefix);
}

__attribute__((noinline, noclone)) char *text_decimal(char *first, uint64_t value) {
    *first = 0;
    do {
        unsigned digit;
        if (value <= UINT32_MAX) {
            uint32_t low = (uint32_t)value;
            digit = low % 10U;
            value = low / 10U;
        } else {
            digit = (unsigned)(value % 10U);
            value /= 10U;
        }
        *--first = (char)('0' + digit);
    } while (value);
    return first;
}

void text_u64(Text *text, uint64_t value) {
    char digits[21];
    text_append(text, text_decimal(digits + sizeof(digits) - 1, value));
}

void text_i32(Text *text, int32_t value) {
    if (value < 0) {
        text_append(text, "-");
    }
    text_u64(text, value < 0 ? (uint32_t)(-(int64_t)value) : (uint32_t)value);
}

void text_key(Text *text, const char *key, uint64_t value) {
    text_append(text, key);
    text_u64(text, value);
}
