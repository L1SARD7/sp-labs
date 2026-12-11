#include <assert.h>
#include <stdint.h>
#include <stdio.h>

uint32_t app_advance(uint32_t now, uint32_t *next, uint32_t period);

int main(void) {
    uint32_t next = 10;
    assert(app_advance(0, &next, 20) == 0 && next == 10);
    assert(app_advance(10, &next, 20) == 1 && next == 30);
    /* One sample at 110 ms replaces five elapsed deadlines, without drift. */
    assert(app_advance(110, &next, 20) == 5 && next == 130);
    assert(app_advance(110, &next, 20) == 0 && next == 130);
    assert(app_advance(130, &next, 20) == 1 && next == 150);

    next = UINT32_MAX - 2U;
    assert(app_advance(5, &next, 20) == 1 && next == 17);
    next = 10;
    assert(app_advance(UINT32_MAX - 15U, &next, 20) == 0 && next == 10);

    next = 0;
    assert(app_advance(1000, &next, 1) == 1001 && next == 1001);
    assert(app_advance(1000, &next, 1) == 0 && next == 1001);
    puts("HOST deadlines PASS: early/late, anchored cadence, wrap, no stale replay.");
    return 0;
}
