#include "app.h"
#include "bsp.h"
#include <string.h>
uint32_t app_ms(uint32_t ms) {
    uint32_t step = 1000U / bsp_tick_hz();
    uint32_t n = (ms + step - 1U) / step;
    return n ? n : 1U;
}
bool app_deadline(uint32_t now, uint32_t deadline) { return (int32_t)(now - deadline) >= 0; }
__attribute__((noinline, noclone)) uint32_t app_advance(uint32_t now, uint32_t *next,
                                                     uint32_t period) {
    if (!app_deadline(now, *next))
        return 0;
    uint32_t due = (now - *next) / period + 1U;
    *next += due * period;
    return due;
}
void app_post(QActive *to, enum_t sig, uint64_t at, uint32_t a, uint32_t b) {
    DataEvt *e = Q_NEW(DataEvt, sig);
    e->at = at;
    e->a = a;
    e->b = b;
    e->c = e->d = 0;
    QACTIVE_POST(to, &e->super, NULL);
}
bool app_try_text(QActive *reply, uint16_t tag, Text const *text) {
    TextEvt *e = Q_NEW_X(TextEvt, 0, TEXT_SIG);
    if (!e)
        return false;
    e->reply = reply;
    e->tag = tag;
    memcpy(e->text, text->bytes, sizeof(e->text));
    e->text[sizeof(e->text) - 1] = 0;
    return QACTIVE_POST_X(AO_Console, &e->super, 1, NULL);
}
void app_text(QActive *reply, uint16_t tag, Text const *text) {
    if (!app_try_text(reply, tag, text)) {
        bsp_drop_text();
        if (reply)
            app_post(reply, TX_ACK_SIG, 0, tag, 1);
    }
}
void app_line(char const *line) {
    Text t;
    text_start(&t, line);
    text_append(&t, "\r\n");
    app_text(NULL, 0, &t);
}
bool image_valid(uint8_t const *p) {
    if (get_u32(p) != 0x33474F4C || get_u32(p + 8) > JOURNAL_CAPACITY ||
        get_u32(p + SNAP_COMMIT) != 0xA53CC35A || get_u32(p + SNAP_CRC) != crc32_bytes(p, SNAP_CRC))
        return false;
    Event e;
    for (unsigned i = 0; i < get_u32(p + 8); ++i)
        if (!record_decode(p + 16 + i * RECORD_BYTES, &e))
            return false;
    return true;
}
void image_layout(uint8_t *p, Journal const *j,
                                                  uint32_t generation) {
    memset(p, 255, SNAP_BYTES);
    put_u32(p, 0x33474F4C);
    put_u32(p + 4, generation);
    put_u32(p + 8, j->count);
    put_u32(p + 12, j->sequence);
    for (unsigned i = 0; i < j->count; ++i)
        memcpy(p + 16 + i * RECORD_BYTES, journal_raw(j, i), RECORD_BYTES);
}
void image_prepare(uint8_t *p, Journal const *j, uint32_t generation) {
    image_layout(p, j, generation);
    put_u32(p + SNAP_CRC, crc32_bytes(p, SNAP_CRC));
}
