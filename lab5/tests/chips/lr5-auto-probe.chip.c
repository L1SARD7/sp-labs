/* External probe fixture: PA6 rising -> PA9 rising 5 ms later.
 * The measured MCU image is unchanged. PA9 EXTI uses a rising edge.
 */
#include <wokwi-api.h>

typedef struct {
    pin_t go, out;
    timer_t timer;
    bool active;
} Probe;
static Probe probe;

static void emit_probe(void *context) {
    Probe *p = context;
    if (p->active && pin_read(p->go) == HIGH)
        pin_write(p->out, HIGH);
}

static void go_changed(void *context, pin_t pin, uint32_t value) {
    Probe *p = context;
    (void)pin;
    const bool high = value == HIGH;
    if (high == p->active)
        return;
    p->active = high;
    if (high)
        timer_start(p->timer, 5000, false);
    else {
        timer_stop(p->timer);
        pin_write(p->out, LOW);
    }
}

void chip_init(void) {
    Probe *p = &probe;
    p->active = false;
    p->go = pin_init("GO", INPUT_PULLDOWN);
    p->out = pin_init("OUT", OUTPUT_LOW);
    const timer_config_t timer = {.user_data = p, .callback = emit_probe};
    p->timer = timer_init(&timer);
    const pin_watch_config_t watch = {
        .user_data = p, .edge = BOTH, .pin_change = go_changed
    };
    (void)pin_watch(p->go, &watch);
    go_changed(p, p->go, pin_read(p->go));
}
