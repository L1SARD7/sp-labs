#include "metrics_stm32.h"
#include "rtos_app.h"
#include "board.h"
#include "board_stm32.h"
#include <errno.h>
#include <stddef.h>
#include <sys/types.h>

#ifndef BUILD_ID
#define BUILD_ID "local"
#endif

enum { RX_CAPACITY = 128, STACK_PATTERN = 0xA5A5A5A5 };
static volatile uint64_t time_us;
static RxByte rx_queue[RX_CAPACITY];
static volatile uint16_t rx_head, rx_tail;
static volatile uint32_t dropped, overruns, lost_events, allocation_attempts;
static volatile uint32_t received_bytes;
static volatile uint64_t event_at;
static volatile bool event_pending;
extern uint32_t _estack, _stack_bottom;

uint64_t metrics_now_us(void *context)
{
    (void)context;
    const uint32_t prior = __get_PRIMASK();
    __disable_irq();
    uint32_t ticks = SysTick->VAL;
    /* COUNTFLAG is read-to-clear, independently of the pending/active ISR.
     * A reader or metrics_tick can own a wrap, exactly once under PRIMASK.
     * Thus a priority-0 UART may safely preempt the priority-1 SysTick. */
    if (SysTick->CTRL & SysTick_CTRL_COUNTFLAG_Msk) {
        time_us += 1000;
        ticks = SysTick->VAL;
    }
    const uint64_t whole = time_us;
    /* COUNTFLAG asserts at VAL=0, one core cycle before reload. */
    const uint32_t cycles = ticks ? SysTick->LOAD - ticks : 0;
    __set_PRIMASK(prior);
    /* Exactly floor(cycles/48) for the fixed 48 MHz / 1 kHz timebase. */
    return whole + ((cycles * UINT32_C(43691)) >> 21);
}

void metrics_tick(void)
{
    /* If UART already consumed COUNTFLAG, do not count this tick twice. */
    (void)metrics_now_us(NULL);
}

void metrics_stack_paint(void)
{
    uint32_t *const current = (uint32_t *)__get_MSP();
    for (uint32_t *p = &_stack_bottom; p + 16 < current; ++p) {
        *p = STACK_PATTERN;
    }
}

static uint32_t stack_used(void *context)
{
    (void)context;
    uint32_t *p = &_stack_bottom;
    while (p < &_estack && *p == STACK_PATTERN) {
        ++p;
    }
    return (uint32_t)((uintptr_t)&_estack - (uintptr_t)p);
}

caddr_t _sbrk(int increment)
{
    (void)increment;
    ++allocation_attempts;
    errno = ENOMEM;
    return (caddr_t)-1;
}

static uint32_t heap_calls(void *context)
{
    (void)context;
    return allocation_attempts;
}

static bool receive_irq(USART_TypeDef *uart, uint8_t source)
{
    const uint32_t flags = uart->ISR;
    const bool received = (flags & USART_ISR_RXNE_RXFNE) != 0;
    /* Drain RDR before bookkeeping so the next frame has room to arrive. */
    const uint8_t byte = received ? (uint8_t)uart->RDR : 0;
    rtos_irq_enter();
    if (flags & USART_ISR_ORE) {
        ++overruns;
        uart->ICR = USART_ICR_ORECF;
    }
    if (flags & (USART_ISR_FE | USART_ISR_NE | USART_ISR_PE)) {
        uart->ICR = USART_ICR_FECF | USART_ICR_NECF | USART_ICR_PECF;
    }
    if (received) {
        ++received_bytes;
        const uint16_t next = (uint16_t)((rx_head + 1U) % RX_CAPACITY);
        if (next == rx_tail) {
            ++dropped;
        } else {
            rx_queue[rx_head] = (RxByte){(uint32_t)metrics_now_us(NULL), byte, source};
            __DMB();
            rx_head = next;
        }
        /* The command task also polls every tick. Notify once per line,
         * instead of doing kernel wake/yield work for every character. */
        return byte == '\r' || byte == '\n';
    }
    return false;
}

void USART1_IRQHandler(void)
{
    if(receive_irq(USART1,1)) rtos_rx_wake_from_isr();
    rtos_irq_exit();
}

void USART2_IRQHandler(void)
{
    if(receive_irq(USART2,0)) rtos_rx_wake_from_isr();
    extern void board_uart_tx_irq(void);
    board_uart_tx_irq();
    rtos_irq_exit();
}

uint32_t metrics_rx_bytes(void) { return received_bytes; }

void EXTI4_15_IRQHandler(void)
{
    rtos_irq_enter();
    const uint32_t rising = EXTI->RPR1;
    if (rising & GPIO_PIN_9) {
        EXTI->RPR1 = GPIO_PIN_9;
        if (event_pending) {
            ++lost_events;
        } else {
            event_at = metrics_now_us(NULL);
            __DMB();
            event_pending = true;
            rtos_event_wake_from_isr();
        }
    }
    rtos_irq_exit();
}

static bool take_rx(void *context, RxByte *byte)
{
    (void)context;
    const uint32_t prior = __get_PRIMASK();
    __disable_irq();
    const bool available = rx_tail != rx_head;
    if (available) {
        *byte = rx_queue[rx_tail];
        rx_tail = (uint16_t)((rx_tail + 1U) % RX_CAPACITY);
    }
    __set_PRIMASK(prior);
    return available;
}

static bool take_event(void *context, uint64_t *at)
{
    (void)context;
    const uint32_t prior = __get_PRIMASK();
    __disable_irq();
    const bool available = event_pending;
    if (available) {
        *at = event_at;
        event_pending = false;
    }
    __set_PRIMASK(prior);
    return available;
}

static void set_probe(void *context, Probe probe, bool high)
{
    (void)context;
    static GPIO_TypeDef *const ports[] = {GPIOB, GPIOA, GPIOA, GPIOA, GPIOA};
    static const uint16_t pins[] = {GPIO_PIN_1, GPIO_PIN_4, GPIO_PIN_6, GPIO_PIN_8, GPIO_PIN_7};
    ports[probe]->BSRR = high ? pins[probe] : (uint32_t)pins[probe] << 16U;
}

static uint32_t drops(void *context)
{
    (void)context;
    return dropped;
}

static uint32_t ores(void *context)
{
    (void)context;
    return overruns;
}

static uint32_t event_drops(void *context)
{
    (void)context;
    return lost_events;
}

void metrics_board_init(void)
{
    /* UART outranks the unmasked SysTick instrumentation. Epoch ownership
     * is serialized inside metrics_now_us, even when SysTick is active. */
    HAL_NVIC_SetPriority(SysTick_IRQn, 1, 0);
    GPIO_InitTypeDef pin = {.Mode = GPIO_MODE_OUTPUT_PP, .Speed = GPIO_SPEED_FREQ_LOW};
    pin.Pin = GPIO_PIN_6 | GPIO_PIN_7 | GPIO_PIN_8;
    HAL_GPIO_Init(GPIOA, &pin);
    pin.Pin = GPIO_PIN_1;
    HAL_GPIO_Init(GPIOB, &pin);
    pin.Pin = GPIO_PIN_9;
    pin.Mode = GPIO_MODE_IT_RISING;
    pin.Pull = GPIO_PULLDOWN;
    HAL_GPIO_Init(GPIOA, &pin);
    HAL_NVIC_SetPriority(EXTI4_15_IRQn, 1, 0);
    HAL_NVIC_EnableIRQ(EXTI4_15_IRQn);

    __HAL_RCC_USART1_CLK_ENABLE();
    pin = (GPIO_InitTypeDef){.Pin = GPIO_PIN_10, .Mode = GPIO_MODE_AF_PP, .Pull = GPIO_PULLUP,
                            .Alternate = GPIO_AF1_USART1};
    HAL_GPIO_Init(GPIOA, &pin);
    USART1->CR1 = 0;
    USART1->BRR = 417;
    USART1->CR1 = USART_CR1_UE | USART_CR1_RE | USART_CR1_RXNEIE_RXFNEIE;
    SET_BIT(USART2->CR1, USART_CR1_RXNEIE_RXFNEIE);
    HAL_NVIC_SetPriority(USART1_IRQn, 0, 0);
    HAL_NVIC_SetPriority(USART2_IRQn, 0, 0);
    HAL_NVIC_EnableIRQ(USART1_IRQn);
    HAL_NVIC_EnableIRQ(USART2_IRQn);
}

const RecorderIo *recorder_board(void)
{
    static RecorderIo io;
    io = (RecorderIo){
        .base = board_start(), .now_us = metrics_now_us, .receive = take_rx,
        .take_probe_event = take_event, .probe = set_probe, .rx_dropped = drops,
        .rx_overruns = ores, .event_dropped = event_drops,
        .stack_used = stack_used, .heap_attempts = heap_calls,
        .build_id = BUILD_ID, .domain = "Wokwi",
    };
    metrics_board_init();
    return &io;
}
