#include <wokwi-api.h>

enum { UART_BAUD = 115200 }; /* 8 data bits, no parity, 1 stop. */
typedef struct {
    pin_t enabled, event, gate, tx;
    timer_t event_timer, poll_timer, tx_timer;
    uint32_t random, tx_phase;
    bool high, previous_gate, tx_busy;
    const uint8_t *tx_bytes;
    uint16_t tx_length, tx_index;
    uint8_t tx_bit;
    uint8_t flood[280];
} Stimulus;
static Stimulus stimulus;

static void tx_tick(void *context)
{
    Stimulus *device = context;
    if (device->tx_bit == 10) {
        device->tx_bit = 0;
        if (++device->tx_index == device->tx_length) {
            device->tx_busy = false;
            return;
        }
    }
    uint32_t level = LOW;
    if (device->tx_bit == 9) {
        level = HIGH;
    } else if (device->tx_bit) {
        level = (device->tx_bytes[device->tx_index] >> (device->tx_bit - 1U)) & 1U;
    }
    pin_write(device->tx, level);
    ++device->tx_bit;
    /* Alternate 8/9 us ticks; accumulated timing error stays below 1 us. */
    device->tx_phase += 1000000U;
    const uint32_t delay_us = device->tx_phase / UART_BAUD;
    device->tx_phase %= UART_BAUD;
    timer_start(device->tx_timer, delay_us, false);
}

static bool transmit(Stimulus *device, const uint8_t *bytes, uint16_t length)
{
    if (device->tx_busy || !length) { return false; }
    device->tx_bytes = bytes;
    device->tx_length = length;
    device->tx_index = device->tx_bit = 0;
    device->tx_phase = 0;
    device->tx_busy = true;
    tx_tick(device);
    return true;
}

static void timer_event(void *context)
{
    Stimulus *device = context;
    device->high = !device->high;
    pin_write(device->event, device->high);
    if (device->high) { timer_start(device->event_timer, 2000, false); }
}

static void poll_inputs(void *context)
{
    Stimulus *device = context;
    const bool gate = pin_read(device->gate) == HIGH;
    if (gate && !device->previous_gate && pin_read(device->enabled) == HIGH) {
        device->random = device->random * 1664525U + 1013904223U;
        timer_start(device->event_timer, 5000U + device->random % 99900U, false);
        (void)transmit(device, device->flood, sizeof(device->flood));
    }
    device->previous_gate = gate;
}

void chip_init(void)
{
    Stimulus *device = &stimulus;
    device->random = 0x5EED0030;
    device->enabled = pin_init("EN", INPUT);
    device->event = pin_init("EVENT", OUTPUT_HIGH);
    device->high = true;
    device->gate = pin_init("GO", INPUT);
    device->tx = pin_init("TX", OUTPUT_HIGH);
    static const char command[] = "status\n";
    for (unsigned i = 0; i < sizeof(device->flood); ++i) {
        device->flood[i] = (uint8_t)command[i % (sizeof(command) - 1U)];
    }
    const timer_config_t event = {.user_data = device, .callback = timer_event};
    const timer_config_t poll = {.user_data = device, .callback = poll_inputs};
    const timer_config_t tx = {.user_data = device, .callback = tx_tick};
    device->event_timer = timer_init(&event);
    device->poll_timer = timer_init(&poll);
    device->tx_timer = timer_init(&tx);
    timer_start(device->event_timer, 2000, false);
    timer_start(device->poll_timer, 100, true);
    static const uint8_t hello[] = "SOURCE_V5_READY\n";
    (void)transmit(device, hello, sizeof(hello) - 1U);
}
