#include "bsp.h"
#include "app.h"
#include "board.h"
#include "board_stm32.h"
#include "semphr.h"
#include <errno.h>
#include <string.h>
#include <sys/types.h>
#ifndef BUILD_ID
#define BUILD_ID "local"
#endif
enum { N_AO = 5 };
/* ARMv6-M accesses these private counters as 32-bit words. Four-byte
 * alignment avoids wasted BSS padding without changing any public ABI. */
static volatile uint64_t whole_us __attribute__((aligned(4)));
static uint64_t clock_last __attribute__((aligned(4)));
static uint32_t clock_backsteps;
static volatile bool running;
static uint64_t scheduler_begin, first_task, irq_begin, irq_total, idle_total, switched_at,
    idle_phase;
volatile uint32_t lr4_irq_depth __attribute__((used, externally_visible));
#define irq_depth lr4_irq_depth
static unsigned current;
static uint32_t kernel_tick_ms, tick_deferred;
static QActive *registry[N_AO + 1];
static uint8_t stack_words[N_AO + 1], queue_capacity[N_AO + 1], queue_peak[N_AO + 1];
static uint32_t received, dropped, ores, probe_lost, text_lost, heap_attempts;
volatile BspRxGate bsp_rx_gate __attribute__((section(".bss.lr5_rx_gate")));
extern volatile uint32_t lr4_port_nesting, lr4_mask_active;
_Static_assert(sizeof(BspRxGate) == 92, "RX static budget");
static StaticTask_t idle_tcb;
static StackType_t idle_stack[configMINIMAL_STACK_SIZE];
static TaskStatus_t task_view;
static UBaseType_t task_count;
static uint64_t task_total;
static PerfStat rtc[N_AO], tick_cost;
static int error_words[N_AO + 2];
static struct {
    char bytes[48];
    uint64_t at;
    uint8_t used, escape;
    bool invalid, cr, discard;
} rx[2];
extern uint32_t _estack, _stack_bottom;
extern void board_emergency_write(char const *), board_uart_send_frame(char const *),
    board_adc_start_async(void);
extern bool board_adc_read_async(uint16_t *);
/* Caller already owns the BSP mask; avoid another lock/unlock pair in IRQ
 * accounting and scheduler tracing, where every extra instruction delays RX. */
static uint64_t clock_read_locked(void) {
    uint32_t ticks = SysTick->VAL;
    if (SysTick->CTRL & SysTick_CTRL_COUNTFLAG_Msk) {
        whole_us += 1000;
        /* The same observed wrap advances both clocks, even if the actual
         * SysTick exception is delayed behind UART. No second HAL increment. */
        ++uwTick; /* This BSP's hardware period is fixed at 1 ms. */
        ticks = SysTick->VAL;
    }
    uint64_t base = whole_us;
    uint32_t cycles = ticks ? SysTick->LOAD - ticks : 0;
    uint64_t now = base + ((cycles * UINT32_C(43691)) >> 21);
    if (now < clock_last) {
        ++clock_backsteps;
        now = clock_last;
    }
    clock_last = now;
    return now;
}
uint64_t metrics_now_us(void *p) {
    (void)p;
    uint32_t key = rtos_lock();
    uint64_t now = clock_read_locked();
    rtos_unlock(key);
    return now;
}
uint64_t bsp_now(void) { return metrics_now_us(NULL); }
__attribute__((noinline, noclone)) uint32_t bsp_ms(void) { return HAL_GetTick(); }
void metrics_tick(void) { (void)bsp_now(); }
void metrics_stack_paint(void) {
    uint32_t *top = (uint32_t *)__get_MSP();
    for (uint32_t *p = &_stack_bottom; p + 16 < top; ++p)
        *p = 0xA5A5A5A5;
}
uint32_t bsp_stack(void) {
    uint32_t *p = &_stack_bottom;
    while (p < &_estack && *p == 0xA5A5A5A5)
        ++p;
    return (uint32_t)((uintptr_t)&_estack - (uintptr_t)p);
}
caddr_t _sbrk(int n) {
    (void)n;
    ++heap_attempts;
    errno = ENOMEM;
    return (caddr_t)-1;
}
int *__errno(void) { return &error_words[__get_IPSR() ? N_AO + 1 : current]; }
void _init(void) {}
void _fini(void) {}
uint32_t bsp_tick_hz(void) { return configTICK_RATE_HZ; }
char const *bsp_build(void) { return BUILD_ID; }
uint32_t bsp_rx(void) { return received; }
uint32_t bsp_rx_dropped(void) { return dropped; }
/* Only the raw USART1 producer may preempt this update. Its short NVIC gate
 * makes shared counter increments atomic without opening a kernel mask. */
static void rx_add(uint32_t *counter, uint32_t n) {
    uint32_t enabled = NVIC_GetEnableIRQ(USART1_IRQn);
    NVIC_DisableIRQ(USART1_IRQn);
    *counter += n;
    __DMB();
    if (enabled)
        NVIC_EnableIRQ(USART1_IRQn);
}
void bsp_drop_rx(uint32_t bytes) { rx_add(&dropped, bytes); }
uint32_t bsp_rx_ore(void) { return ores; }
uint32_t bsp_event_dropped(void) { return probe_lost; }
uint32_t bsp_text_dropped(void) { return text_lost; }
uint32_t bsp_heap_attempts(void) { return heap_attempts; }
void bsp_drop_text(void) { ++text_lost; }
bool rtos_running(void) { return running; }
void bsp_register(void *o, unsigned words, unsigned capacity) {
    configASSERT(words <= UINT8_MAX && capacity <= UINT8_MAX);
    QActive *ao = o;
    unsigned p = ao->prio;
    registry[p] = ao;
    stack_words[p] = words;
    queue_capacity[p] = capacity;
}
void rtos_trace_queue(void const *q, uint32_t n) {
    for (unsigned p = 1; p <= N_AO; ++p)
        if (registry[p] && registry[p]->eQueue == q && n > queue_peak[p])
            queue_peak[p] = n;
}
void rtos_trace_out(void *t) {
    (void)t;
    if (running && !current && !irq_depth)
        idle_total += bsp_now() - switched_at;
}
void rtos_trace_in(void *task) {
    if (!running)
        return;
    current = 0;
    for (unsigned p = 1; p <= N_AO; ++p)
        if (registry[p] && registry[p]->thread == task)
            current = p;
    switched_at = bsp_now();
    GPIOA->BSRR = (current == AO_SENSOR ? GPIO_PIN_11 : (uint32_t)GPIO_PIN_11 << 16) |
                  (current == AO_LOGGER ? GPIO_PIN_12 : (uint32_t)GPIO_PIN_12 << 16);
    uint32_t pins = (GPIOB->ODR & GPIO_PIN_1) ? (uint32_t)GPIO_PIN_1 << 16 : GPIO_PIN_1;
#ifdef LR5_TRACE_PINS
    pins |= ((GPIO_PIN_2 | GPIO_PIN_6 | GPIO_PIN_7) << 16) |
            ((current & 1U) << 2) | ((current & 6U) << 5);
#endif
    GPIOB->BSRR = pins;
}
void rtos_irq_enter(void) {
    uint32_t k = rtos_lock();
    if (!running) {
        (void)clock_read_locked();
    } else if (!irq_depth++) {
        uint64_t at = clock_read_locked();
        if (!current)
            idle_total += at - switched_at;
        irq_begin = at;
    }
    rtos_unlock(k);
}
void rtos_irq_exit(void) {
    if (!running)
        return;
    uint32_t k = rtos_lock();
    if (irq_depth == 1U) {
        uint64_t at = clock_read_locked();
        irq_total += at - irq_begin;
        switched_at = at;
    }
    --irq_depth;
    rtos_unlock(k);
}
static uint64_t idle_observed(void) {
    uint64_t idle = idle_total;
    if (!current && !irq_depth)
        idle += clock_read_locked() - switched_at;
    uint32_t debit = bsp_rx_gate.idle_irq_us;
    return idle > debit ? idle - debit : 0;
}
void bsp_phase(void) {
    uint32_t k = rtos_lock();
    idle_phase = idle_observed();
    rtos_unlock(k);
}
uint64_t bsp_busy(uint64_t window) {
    uint32_t k = rtos_lock();
    uint64_t total = idle_observed();
    uint64_t idle = total > idle_phase ? total - idle_phase : 0;
    rtos_unlock(k);
    return window > idle ? window - idle : 0;
}
void __real_QHsm_dispatch_(QAsm *, QEvt const *, uint_fast8_t);
void __wrap_QHsm_dispatch_(QAsm *me, QEvt const *e, uint_fast8_t id) {
    uint64_t at = bsp_now();
    __real_QHsm_dispatch_(me, e, id);
    unsigned p = ((QActive *)me)->prio;
    if (p && p <= N_AO)
        perf_add(&rtc[p - 1], (uint32_t)(bsp_now() - at));
}
void bsp_task_enter(void *active) {
    if (!running) {
        first_task = bsp_now();
        kernel_tick_ms = bsp_ms();
        running = true;
        switched_at = first_task;
        rtos_trace_in(((QActive *)active)->thread);
        rtos_mask_start();
    }
}
void vApplicationIdleHook(void) { rtos_deferred_poll(); }
void vApplicationGetIdleTaskMemory(StaticTask_t **t, StackType_t **s, uint32_t *n) {
    *t = &idle_tcb;
    *s = idle_stack;
    *n = configMINIMAL_STACK_SIZE;
}
void vApplicationTickHook(void) {
    BaseType_t wake = pdFALSE;
    QTIMEEVT_TICK_FROM_ISR(0, &wake, NULL);
#ifdef LR5_DIAGNOSTICS
    extern void bsp_xp_tick(void *);
    bsp_xp_tick(&wake);
#endif
    portYIELD_FROM_ISR(wake);
}
void rtos_tick(void) {
    if (!running)
        return;
    extern volatile uint32_t lr4_port_nesting, lr4_mask_active;
    /* A delivered core exception must not mutate scheduler/queue lists when
     * the interrupted frame was protected. Keep the hardware clock running;
     * service the elapsed kernel ticks in the next safe SysTick instead. */
    if (lr4_mask_active || lr4_port_nesting || irq_depth != 1U) {
        ++tick_deferred;
        return;
    }
    extern void FreeRTOS_SysTick_Handler(void);
    uint64_t at = bsp_now();
    uint32_t now = bsp_ms();
    uint32_t const step = 1000U / configTICK_RATE_HZ;
    if ((uint32_t)(now - kernel_tick_ms) < step)
        return;
    GPIOA->BSRR = GPIO_PIN_15;
    unsigned budget = 4;
    do {
        kernel_tick_ms += step;
        FreeRTOS_SysTick_Handler();
    } while (--budget && (uint32_t)(now - kernel_tick_ms) >= step);
    perf_add(&tick_cost, (uint32_t)(bsp_now() - at));
    GPIOA->BSRR = (uint32_t)GPIO_PIN_15 << 16;
}
void vPortSetupTimerInterrupt(void) {
    SysTick->LOAD = SystemCoreClock / 1000U - 1U;
    SysTick->CTRL = SysTick_CTRL_CLKSOURCE_Msk | SysTick_CTRL_TICKINT_Msk | SysTick_CTRL_ENABLE_Msk;
}
void QF_onStartup(void) { scheduler_begin = bsp_now(); }
void QF_onCleanup(void) {}
#ifdef LR5_POWER_CUT
_Noreturn void bsp_power_cut(void) {
    NVIC_SystemReset();
    for (;;)
        __NOP();
}
#endif
static void fatal_number(uint32_t value) {
    char digits[21];
    board_emergency_write(text_decimal(digits + sizeof(digits) - 1, value));
}
_Noreturn void bsp_fatal(char const *m, int id) {
    (void)rtos_lock();
    board_emergency_write("FATAL qp module=");
    board_emergency_write(m);
    board_emergency_write(" id=");
    fatal_number((uint32_t)id);
    board_emergency_write("\r\nEND_FATAL\r\n");
    for (;;)
        __NOP();
}
Q_NORETURN Q_onError(char const *const m, int_t const id) {
    bsp_fatal(m, id);
}
_Noreturn void rtos_assert(void) { bsp_fatal("FreeRTOS", 1); }
_Noreturn void rtos_ready_failure(uint32_t s) { bsp_fatal("Ready", s); }
void vApplicationStackOverflowHook(TaskHandle_t t, char *n) {
    (void)t;
    (void)n;
    bsp_fatal("stack_overflow", 2);
}
void vApplicationMallocFailedHook(void) { bsp_fatal("heap", 3); }
static void receive_byte(USART_TypeDef *u, unsigned source, BaseType_t *wake,
                         uint32_t flags) {
    extern void board_uart_echo(uint8_t);
    uint8_t b = (uint8_t)(flags >> 8);
    bool present = (flags & USART_ISR_RXNE_RXFNE) != 0;
    if (flags & USART_ISR_ORE) {
        rx_add(&ores, 1);
        u->ICR = USART_ICR_ORECF;
    }
    if (flags & (USART_ISR_FE | USART_ISR_NE | USART_ISR_PE))
        u->ICR = USART_ICR_FECF | USART_ICR_NECF | USART_ICR_PECF;
    if (!present)
        return;
    if (!source)
        rx_add(&received, 1);
    if (!running) {
        bsp_drop_rx(1);
        return;
    }
    if (b == '\n' && rx[source].cr) {
        rx[source].cr = false;
        return;
    }
    rx[source].cr = b == '\r';
    if (b == '\r' || b == '\n') {
        if (!source)
            board_uart_echo('\r');
        if (!source && rx[source].used && rx[source].bytes[rx[source].used - 1] == ' ')
            --rx[source].used;
        if (!rx[source].used && !rx[source].invalid && !rx[source].discard)
            return;
#ifndef LR5_DIAGNOSTICS
        if (!rx[source].invalid && !rx[source].discard && rx[source].used == 6 &&
            !memcmp(rx[source].bytes, "status", 6)) {
            bsp_status_from_isr(rx[source].at, wake);
            rx[source].used = rx[source].escape = 0;
            return;
        }
#endif
        LineEvt *e;
        Q_NEW_X_FROM_ISR(e, LineEvt, 0, COMMAND_SIG);
        if (e) {
            e->at = rx[source].at;
            e->source = source;
            e->invalid = rx[source].invalid ? 1 : rx[source].discard ? 2 : 0;
            memcpy(e->line, rx[source].bytes, rx[source].used);
            e->line[rx[source].used] = 0;
            if (!QACTIVE_POST_X_FROM_ISR(AO_Console, &e->super, 1, wake, NULL))
                bsp_drop_rx(rx[source].used + 1U);
        } else
            bsp_drop_rx(rx[source].used + 1U);
        rx[source].used = rx[source].escape = 0;
        rx[source].invalid = rx[source].discard = false;
        return;
    }
    if (!source && !rx[source].used)
        rx[source].at = bsp_now();
    if (b == 0x1b) {
        rx[source].escape = 1;
        return;
    }
    if (rx[source].escape) {
        if (rx[source].escape == 1 && (b == '[' || b == 'O'))
            rx[source].escape = 2;
        else if (b >= 0x40 && b <= 0x7e)
            rx[source].escape = 0;
        return;
    }
    if (b == 8 || b == 127) {
        if (rx[source].used) {
            --rx[source].used;
            if (!source)
                board_uart_echo(8);
        }
        return;
    }
    if (!source && (b == 3 || b == 21)) {
        rx[source].used = 0;
        rx[source].invalid = rx[source].discard = false;
        board_uart_echo(21);
        return;
    }
    if (b >= 128) {
        rx[source].invalid = true;
        return;
    }
    if (!source) {
        if (b == 9)
            b = ' ';
        if (b >= 'A' && b <= 'Z')
            b += 'a' - 'A';
        if (b == ' ' && (!rx[source].used || rx[source].bytes[rx[source].used - 1] == ' '))
            return;
    }
    if (b < 32)
        return;
    if (rx[source].used < 47) {
        rx[source].bytes[rx[source].used++] = b;
        if (!source)
            board_uart_echo(b);
    } else
        rx[source].discard = true;
}
static uint32_t receive_sample(USART_TypeDef *u) {
    uint32_t flags = u->ISR;
    uint32_t b = flags & USART_ISR_RXNE_RXFNE ? u->RDR : 0;
    return (flags & 255U) | ((uint32_t)b << 8);
}
/* Read-only raw clock: no COUNTFLAG consumption or shared 64-bit clock write.
 * Unsigned differences retain short elapsed intervals across either wrap. */
static uint32_t rx_clock(void) {
    uint32_t ms = uwTick, ticks = SysTick->VAL;
    uint32_t after = uwTick;
    if (after != ms) {
        ms = after;
        ticks = SysTick->VAL;
    }
    uint32_t cycles = ticks ? SysTick->LOAD - ticks : 0;
    return ms * 1000U + ((cycles * UINT32_C(43691)) >> 21);
}
static uint32_t rx_elapsed(uint32_t from, uint32_t to) {
    int32_t age = (int32_t)(to - from);
    /* A core tick can be pending behind the current exception at VAL wrap. */
    return age < 0 ? (uint32_t)(age + 1000) : (uint32_t)age;
}
/* Shared by raw RX and the TXE-only path. A tracked outer IRQ already owns
 * the elapsed interval; raw RX never charges while that depth is nonzero. */
static __attribute__((noinline, noclone)) void fast_irq_charge(uint32_t started) {
    uint32_t cost = rx_elapsed(started, rx_clock());
    bsp_rx_gate.extra_irq_us += cost;
    if (!current)
        bsp_rx_gate.idle_irq_us += cost;
}
void USART1_IRQHandler(void) {
    uint32_t flags = receive_sample(USART1); /* RDR first, even under a mask. */
    bool outer = irq_depth++ == 0;
    uint32_t at = rx_clock(), started = at;
    unsigned budget = 8;
    for (;;) {
        if (flags & USART_ISR_ORE) {
            ++ores;
            USART1->ICR = USART_ICR_ORECF;
        }
        if (flags & (USART_ISR_FE | USART_ISR_NE | USART_ISR_PE))
            USART1->ICR = USART_ICR_FECF | USART_ICR_NECF | USART_ICR_PECF;
        if (flags & USART_ISR_RXNE_RXFNE) {
            ++received;
            uint8_t head = bsp_rx_gate.head;
            uint8_t next = (head + 1U) & (BSP_RX_CAPACITY - 1U);
            if (!running || next == bsp_rx_gate.tail)
                ++dropped;
            else {
                bsp_rx_gate.at[head] = at;
                bsp_rx_gate.bytes[head] = (uint8_t)(flags >> 8);
                __DMB();
                bsp_rx_gate.head = next;
                /* One complete line, or half the ring, is enough work to
                 * wake the parser. Avoid a full accounting IRQ per byte. */
                if (((next - bsp_rx_gate.tail) & (BSP_RX_CAPACITY - 1U)) >= 8U ||
                    (uint8_t)(flags >> 8) < 32U)
                    bsp_rx_gate.ready = 1;
            }
        }
        if (!--budget)
            break;
        flags = receive_sample(USART1);
        if (!(flags & (USART_ISR_RXNE_RXFNE | USART_ISR_ORE | USART_ISR_FE |
                        USART_ISR_NE | USART_ISR_PE)))
            break;
        at = rx_clock();
    }
    if (running && outer)
        fast_irq_charge(started);
    --irq_depth;
    if (!lr4_port_nesting && !lr4_mask_active && bsp_rx_gate.ready)
        NVIC_SetPendingIRQ(USART2_IRQn);
}
static __attribute__((noinline, noclone)) void receive_deferred(BaseType_t *wake) {
    /* Clear before consuming so a preempting producer cannot lose its wake.
     * A stale ready hint is harmless: at most one extra empty consumer IRQ. */
    bsp_rx_gate.ready = 0;
    for (unsigned n = 0; n < 8 && bsp_rx_gate.head != bsp_rx_gate.tail; ++n) {
        uint8_t tail = bsp_rx_gate.tail;
        __DMB();
        uint32_t at = bsp_rx_gate.at[tail];
        uint8_t byte = bsp_rx_gate.bytes[tail];
        if (!rx[1].used) {
            uint64_t now = bsp_now();
            uint32_t age = rx_elapsed(at, rx_clock());
            rx[1].at = now > age ? now - age : 0;
        }
        bsp_rx_gate.tail = (tail + 1U) & (BSP_RX_CAPACITY - 1U);
        receive_byte(USART1, 1, wake, USART_ISR_RXNE_RXFNE | (uint32_t)byte << 8);
    }
    if (bsp_rx_gate.head != bsp_rx_gate.tail)
        bsp_rx_gate.ready = 1;
}
static BaseType_t tx_wake;
void USART2_IRQHandler(void) {
    uint32_t flags = receive_sample(USART2);
    /* Most UART interrupts only advance TX by one byte. Keep the tracked
     * depth, but use the read-only short clock instead of two kernel locks
     * and full SysTick64 samples. TC/RX/parse still use the normal path. */
    if (running && !bsp_rx_gate.ready && !(flags & 47U) &&
        (USART2->CR1 & USART_CR1_TXEIE_TXFNFIE)) {
        bool outer = irq_depth++ == 0;
        uint32_t at = rx_clock();
        extern void board_uart_tx_irq(void);
        board_uart_tx_irq();
        if (outer)
            fast_irq_charge(at);
        --irq_depth;
        return;
    }
    BaseType_t wake = pdFALSE;
    rtos_irq_enter();
    receive_byte(USART2, 0, &wake, flags);
    receive_deferred(&wake);
    tx_wake = pdFALSE;
    extern void board_uart_tx_irq(void);
    board_uart_tx_irq();
    portYIELD_FROM_ISR(wake || tx_wake);
    rtos_irq_exit();
}
void EXTI4_15_IRQHandler(void) {
    BaseType_t wake = pdFALSE;
    rtos_irq_enter();
    if (EXTI->RPR1 & GPIO_PIN_9) {
        EXTI->RPR1 = GPIO_PIN_9;
        if (running) {
            DataEvt *e;
            Q_NEW_X_FROM_ISR(e, DataEvt, 1, PROBE_SIG);
            if (e) {
                e->at = bsp_now();
                e->a = e->b = e->c = e->d = 0;
                if (!QACTIVE_POST_X_FROM_ISR(AO_Controller, &e->super, 1, &wake, NULL))
                    ++probe_lost;
            } else
                ++probe_lost;
        }
    }
    portYIELD_FROM_ISR(wake);
    rtos_irq_exit();
}
void rtos_uart_complete_from_isr(void) {
    static QEvt const done = QEVT_INITIALIZER(TX_DONE_SIG);
    if (running)
        QACTIVE_POST_FROM_ISR(AO_Console, &done, &tx_wake, NULL);
}
void rtos_uart_wait_completion(void) {}
bool rtos_uart_write(char const *s) {
    (void)s;
    if (!running)
        return false;
    bsp_fatal("UART_owner", 1);
}
void rtos_sleep_ms(uint32_t ms) {
    (void)ms;
    bsp_fatal("blocking_delay", 1);
}
void bsp_uart_start(char const *s) { board_uart_send_frame(s); }
bool bsp_lid(void) { return (LID_GPIO->IDR & LID_INPUT) != 0; }
void bsp_lid_led(bool b) { LID_GPIO->BSRR = b ? LID_LED : (uint32_t)LID_LED << 16; }
void bsp_probe(unsigned p, bool high) {
    static uint16_t const pins[] = {GPIO_PIN_1, GPIO_PIN_4, GPIO_PIN_6, GPIO_PIN_8, GPIO_PIN_7};
    (p ? GPIOA : GPIOB)->BSRR = high ? pins[p] : (uint32_t)pins[p] << 16;
}
void bsp_adc_start(void) { board_adc_start_async(); }
bool bsp_adc_read(uint16_t *r) { return board_adc_read_async(r); }
void bsp_init(void) {
    metrics_stack_paint();
    (void)board_start();
    GPIO_InitTypeDef p = {.Pin = GPIO_PIN_4 | GPIO_PIN_6 | GPIO_PIN_7 | GPIO_PIN_8 | GPIO_PIN_11 |
                                 GPIO_PIN_12 | GPIO_PIN_15,
                          .Mode = GPIO_MODE_OUTPUT_PP,
                          .Speed = GPIO_SPEED_FREQ_LOW};
    HAL_GPIO_Init(GPIOA, &p);
    p.Pin = GPIO_PIN_1;
#ifdef LR5_TRACE_PINS
    p.Pin |= GPIO_PIN_2 | GPIO_PIN_6 | GPIO_PIN_7;
#endif
    HAL_GPIO_Init(GPIOB, &p);
    p.Pin = GPIO_PIN_9;
    p.Mode = GPIO_MODE_IT_RISING;
    p.Pull = GPIO_PULLDOWN;
    HAL_GPIO_Init(GPIOA, &p);
    __HAL_RCC_USART1_CLK_ENABLE();
    p.Pin = GPIO_PIN_10;
    p.Mode = GPIO_MODE_AF_PP;
    p.Pull = GPIO_PULLUP;
    p.Alternate = GPIO_AF1_USART1;
    HAL_GPIO_Init(GPIOA, &p);
    USART1->CR1 = 0;
    USART1->BRR = 417;
    USART1->CR1 = USART_CR1_FIFOEN | USART_CR1_UE | USART_CR1_RE | USART_CR1_RXNEIE_RXFNEIE;
    SET_BIT(USART2->CR1, USART_CR1_RXNEIE_RXFNEIE);
    HAL_NVIC_SetPriority(USART1_IRQn, 0, 0);
    HAL_NVIC_SetPriority(USART2_IRQn, 1, 0);
    HAL_NVIC_SetPriority(EXTI4_15_IRQn, 1, 0);
    HAL_NVIC_EnableIRQ(USART1_IRQn);
    HAL_NVIC_EnableIRQ(USART2_IRQn);
    HAL_NVIC_EnableIRQ(EXTI4_15_IRQn);
    p.Pin = I2C_SDA | I2C_SCL;
    p.Mode = GPIO_MODE_INPUT;
    p.Alternate = 0;
    HAL_GPIO_Init(I2C_GPIO, &p);
    HAL_GPIO_WritePin(I2C_GPIO, I2C_SDA | I2C_SCL, GPIO_PIN_RESET);
    bsp_i2c_release();
    Text boot;
    text_start(&boot, "BOOT lab=5 build=");
    text_append(&boot, bsp_build());
    text_append(&boot, " clock=SysTick64 units=us domain=Wokwi console=115200 "
                       "kernel=FreeRTOS-V11.1.0 framework=QP/C-8.1.6\r\n");
    board_emergency_write(boot.bytes);
}
void bsp_tasks_begin(void) {
    task_count = N_AO + 1;
    task_total = bsp_now();
}
static void perf_line(Text *t, char const *name, PerfStat const *p) {
    perf_format(t, "OS_STAT name=", name, p);
}
bool bsp_tasks_line(unsigned line, Text *t) {
    if (line < task_count) {
        TaskHandle_t handle = line < N_AO ? registry[line + 1]->thread : xTaskGetIdleTaskHandle();
        vTaskGetInfo(handle, &task_view, pdTRUE, eInvalid);
        TaskStatus_t const *s = &task_view;
        unsigned words = configMINIMAL_STACK_SIZE;
        for (unsigned p = 1; p <= N_AO; ++p)
            if (registry[p] && registry[p]->thread == s->xHandle)
                words = stack_words[p];
        text_start(t, "TASK name=");
        text_append(t, s->pcTaskName);
        text_key(t, " priority=", s->uxCurrentPriority);
        text_key(t, " state=", s->eCurrentState);
        text_key(t, " runtime_us=", s->ulRunTimeCounter);
        text_key(t, " permille=", task_total ? s->ulRunTimeCounter * 1000U / task_total : 0);
        text_key(t, " stack_reserved_bytes=", words * 4U);
        text_key(t, " stack_free_min_bytes=", s->usStackHighWaterMark * 4U);
    } else
        switch (line - task_count) {
        case 0:
            text_start(t, "HEAP total=0");
            break;
        case 1:
            text_start(t, "OS_COUNTS");
            text_key(t, " at_us=", bsp_now());
            text_key(t, " native_total_us=", task_total);
            text_key(t, " kernel_tick_hz=", configTICK_RATE_HZ);
            text_key(t, " irq_us=", irq_total + bsp_rx_gate.extra_irq_us);
            text_key(t, " tx_dropped=", text_lost);
            text_key(t, " clock_backsteps=", clock_backsteps);
            text_key(t, " defer=", tick_deferred);
            break;
        case 2:
            perf_line(t, "tick_body", &tick_cost);
            break;
        case 3:
            text_start(t, "OS_STARTUP");
            text_key(t, " scheduler_begin_us=", scheduler_begin);
            text_key(t, " first_task_us=", first_task);
            text_key(t, " bootstrap_us=", first_task - scheduler_begin);
            break;
        case 4:
            text_start(t, "END_TASKS");
            break;
        default:
            return false;
        }
    text_append(t, "\r\n");
    return true;
}
bool bsp_qstat_line(unsigned line, Text *t) {
    if (line < N_AO) {
        unsigned p = line + 1;
        text_start(t, "QUEUE prio=");
        text_u64(t, p);
        text_key(t, " max_used=", queue_peak[p]);
        text_key(t, " capacity=", queue_capacity[p]);
        text_key(t, " used=", uxQueueMessagesWaiting(registry[p]->eQueue));
    } else if (line < N_AO + 4) {
        unsigned p = line - N_AO + 1;
        text_start(t, "POOL id=");
        text_u64(t, p);
        text_key(t, " min_free=", QF_getPoolMin(p));
        text_key(t, " free=", QF_getPoolFree(p));
        text_key(t, " used=", QF_getPoolUse(p));
    } else if (line < N_AO + 4 + N_AO) {
        unsigned p = line - (N_AO + 4) + 1;
        perf_line(t, "rtc", &rtc[p - 1]);
        text_key(t, " ao=", p);
    } else if (line == N_AO + 4 + N_AO) {
        text_start(t, "LOST");
        text_key(t, " lines=", dropped);
        text_key(t, " logs=", text_lost);
        text_key(t, " probes=", probe_lost);
        extern uint32_t board_uart_echo_lost(void);
        text_key(t, " echo=", board_uart_echo_lost());
    } else if (line == N_AO + 5 + N_AO)
        text_start(t, "END_QSTAT");
    else
        return false;
    text_append(t, "\r\n");
    return true;
}
