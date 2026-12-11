"""Exercise production timestamp and RX functions with register models, not MCU timing."""
from pathlib import Path
import os
import subprocess

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/host'
OUT.mkdir(parents=True, exist_ok=True)


def function(source, signature):
    start = source.index(signature)
    brace = source.index('{', start)
    depth, end = 1, brace + 1
    while depth:
        depth += (source[end] == '{') - (source[end] == '}')
        end += 1
    return source[start:end]


source = (ROOT / 'firmware/Platform/metrics_stm32.c').read_text()
control = (ROOT / 'baseline/lab3-control/firmware/Platform/metrics_stm32.c').read_text()
prefix = r'''
#include <assert.h>
#include <stdbool.h>
#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include "recorder_io.h"
typedef struct { uint32_t LOAD, VAL, CTRL; } FakeSysTick;
typedef struct { uint32_t ISR, RDR, ICR; } USART_TypeDef;
static FakeSysTick systick;
#define SysTick (&systick)
#define SysTick_CTRL_COUNTFLAG_Msk (1u << 16)
#define USART_ISR_RXNE_RXFNE (1u << 5)
#define USART_ISR_ORE (1u << 3)
#define USART_ISR_FE (1u << 1)
#define USART_ISR_NE (1u << 2)
#define USART_ISR_PE (1u << 0)
#define USART_ICR_ORECF USART_ISR_ORE
#define USART_ICR_FECF USART_ISR_FE
#define USART_ICR_NECF USART_ISR_NE
#define USART_ICR_PECF USART_ISR_PE
static uint32_t mask;
static bool wrap_before_ctrl, wrap_after_ctrl;
static unsigned ctrl_reads;
static uint32_t model_systick_ctrl(void) {
    assert(mask == 1);
    if(wrap_before_ctrl) {
        systick.CTRL |= SysTick_CTRL_COUNTFLAG_Msk;
        systick.VAL=47951; /* 1 us after wrap */
        wrap_before_ctrl=false;
    }
    uint32_t result=systick.CTRL;
    systick.CTRL &= ~SysTick_CTRL_COUNTFLAG_Msk;
    ++ctrl_reads;
    if(wrap_after_ctrl) {
        systick.CTRL |= SysTick_CTRL_COUNTFLAG_Msk;
        systick.VAL=47951;
        wrap_after_ctrl=false;
    }
    return result;
}
#define __get_PRIMASK() (mask)
#define __disable_irq() (mask = 1)
#define __set_PRIMASK(value) (mask = (value))
/* The timestamp code must pass the mask token back unchanged. This fixture
 * intentionally uses an opaque token unlike PRIMASK; the actual combined
 * NVIC/PRIMASK implementation is exercised by test_irqmask.py. */
static uint32_t rtos_lock(void) { uint32_t prior=mask;mask=1;return UINT32_C(0xa5a50000)|prior; }
static void rtos_unlock(uint32_t token) { assert((token&~1U)==UINT32_C(0xa5a50000));mask=token&1U; }
#define __DMB() ((void)0)
enum { RX_CAPACITY = 128 };
static volatile uint64_t time_us;
static RxByte rx_queue[RX_CAPACITY];
static volatile uint16_t rx_head, rx_tail;
static volatile uint32_t dropped, overruns, received_bytes;
static USART_TypeDef *arrival_uart;
static bool inject_on_profile;
static uint8_t injected_byte;
static unsigned rdr_reads, injected;
static uint8_t model_rdr_read(USART_TypeDef *uart) {
    uint8_t byte=(uint8_t)uart->RDR;
    uart->ISR &= ~USART_ISR_RXNE_RXFNE;
    ++rdr_reads;
    return byte;
}
static void rtos_irq_enter(void) {
    if(inject_on_profile) {
        assert(arrival_uart && !(arrival_uart->ISR & USART_ISR_RXNE_RXFNE));
        arrival_uart->RDR=injected_byte;
        arrival_uart->ISR |= USART_ISR_RXNE_RXFNE;
        inject_on_profile=false;
        ++injected;
    }
}
'''
clock = function(source, 'uint64_t metrics_now_us(void *context)')
clock = clock.replace('SysTick->CTRL', 'model_systick_ctrl()')
tick = function(source, 'void metrics_tick(void)')
control_clock = function(control, 'uint64_t metrics_now_us(void *context)')
control_clock = control_clock.replace('metrics_now_us(', 'control_now_us(', 1)
control_clock = control_clock.replace('SysTick->CTRL', 'model_systick_ctrl()')
rx = function(source, 'static bool receive_irq(USART_TypeDef *uart, uint8_t source)')
rx = rx.replace('uart->RDR', 'model_rdr_read(uart)')
take = function(source, 'static bool take_rx(void *context, RxByte *byte)')
rx_count = function(source, 'uint32_t metrics_rx_bytes(void)')
test = r'''
int main(void) {
    const uint64_t epochs[] = {0, 123000, UINT32_MAX - 300, UINT64_C(0x100000000), UINT64_MAX - 2000};
    systick.LOAD = 47999;
    for (unsigned e = 0; e < sizeof(epochs)/sizeof(epochs[0]); ++e)
        for (unsigned counted = 0; counted < 2; ++counted)
            for (unsigned prior = 0; prior < 2; ++prior)
                for (uint32_t cycles = 0; cycles < 48000; ++cycles) {
                    uint32_t val=47999-cycles;
                    uint64_t expected=epochs[e]+counted*UINT64_C(1000)+(val ? cycles/48 : 0);
                    time_us=epochs[e];systick.VAL=val;
                    systick.CTRL=counted ? SysTick_CTRL_COUNTFLAG_Msk : 0;
                    mask=prior;
                    assert(metrics_now_us(NULL)==expected && mask==prior);
                    assert(!(systick.CTRL & SysTick_CTRL_COUNTFLAG_Msk));
                    time_us=epochs[e];systick.VAL=val;
                    systick.CTRL=counted ? SysTick_CTRL_COUNTFLAG_Msk : 0;
                    mask=prior;
                    assert(control_now_us(NULL)==expected && mask==prior);
                    assert(!(systick.CTRL & SysTick_CTRL_COUNTFLAG_Msk));
                }
    /* UART owns a wrap before SysTick's bookkeeping; the ISR must not add
     * another millisecond. Reverse ordering must give the same timestamp. */
    mask=0;time_us=5000;systick.VAL=47951;systick.CTRL=SysTick_CTRL_COUNTFLAG_Msk;
    assert(metrics_now_us(NULL)==6001);metrics_tick();
    assert(metrics_now_us(NULL)==6001 && time_us==6000);
    systick.CTRL=SysTick_CTRL_COUNTFLAG_Msk;metrics_tick();
    assert(metrics_now_us(NULL)==7001 && time_us==7000);
    /* Wrap between VAL and CTRL: the captured VAL belongs to the old
     * period, so the clock must resample after consuming COUNTFLAG. */
    time_us=8000;systick.VAL=47;systick.CTRL=0;wrap_before_ctrl=true;
    assert(metrics_now_us(NULL)==9001 && time_us==9000);
    /* Wrap after CTRL: the old VAL snapshot is valid. COUNTFLAG remains
     * for the next reader, which must count it exactly once. */
    time_us=10000;systick.VAL=47;systick.CTRL=0;wrap_after_ctrl=true;
    assert(metrics_now_us(NULL)==10999 && time_us==10000);
    assert(metrics_now_us(NULL)==11001 && time_us==11000);
    assert(metrics_now_us(NULL)==11001 && time_us==11000);
    /* COUNTFLAG sets at zero, one core cycle before the reload value. */
    time_us=12000;systick.VAL=0;systick.CTRL=SysTick_CTRL_COUNTFLAG_Msk;
    assert(metrics_now_us(NULL)==13000);
    systick.VAL=47999;assert(metrics_now_us(NULL)==13000);
    systick.CTRL=0;systick.VAL=47999;time_us=5000;mask=0;
    USART_TypeDef uart = {0}; RxByte byte;
    assert(!receive_irq(&uart, 0) && !take_rx(NULL, &byte));
    /* A second character arrives as profiling starts. RDR must already be
     * empty, and the first character must remain in the local capture. */
    arrival_uart=&uart; injected_byte='B'; inject_on_profile=true;
    uart.ISR=USART_ISR_RXNE_RXFNE; uart.RDR='A';
    assert(!receive_irq(&uart,0) && injected==1);
    assert(take_rx(NULL,&byte) && byte.byte=='A');
    assert(!receive_irq(&uart,0));
    assert(take_rx(NULL,&byte) && byte.byte=='B');
    for (unsigned i = 0; i < 1024; ++i) {
        const uint8_t expected = (uint8_t)i;
        uart.ISR = USART_ISR_RXNE_RXFNE; uart.RDR = expected;
        bool wake = receive_irq(&uart, i & 1);
        assert(wake == (expected == '\r' || expected == '\n'));
        assert(take_rx(NULL, &byte));
        assert(byte.byte == expected && byte.source == (i & 1) && byte.arrived_us == 5000);
        assert(!take_rx(NULL, &byte) && mask == 0);
    }
    uart.ISR = USART_ISR_RXNE_RXFNE | USART_ISR_ORE; uart.RDR = 'Q'; uart.ICR = 0;
    assert(!receive_irq(&uart, 1) && overruns == 1 && uart.ICR == USART_ICR_ORECF);
    assert(take_rx(NULL, &byte) && byte.byte == 'Q');
    uart.ISR = USART_ISR_RXNE_RXFNE | USART_ISR_FE;
    uart.RDR = 'R'; uart.ICR = 0;
    assert(!receive_irq(&uart, 0));
    assert(uart.ICR == (USART_ICR_FECF|USART_ICR_NECF|USART_ICR_PECF));
    assert(take_rx(NULL, &byte) && byte.byte == 'R');
    for (unsigned i = 0; i < RX_CAPACITY - 1; ++i) {
        uart.ISR = USART_ISR_RXNE_RXFNE;
        uart.RDR = i; (void)receive_irq(&uart, i & 1);
    }
    uart.ISR = USART_ISR_RXNE_RXFNE;
    uart.RDR = '\r'; assert(receive_irq(&uart, 0) && dropped == 1);
    for (unsigned i = 0; i < RX_CAPACITY - 1; ++i) {
        assert(take_rx(NULL, &byte) && byte.byte == i && byte.source == (i & 1));
    }
    assert(!take_rx(NULL, &byte) && overruns == 1 && dropped == 1);
    assert(metrics_rx_bytes()==1156 && rdr_reads==1156);
    puts("HOST_METRICS_RX PASS: paired COUNTFLAG clocks, wrap races/ownership, zero/reload, mask restoration and RX bytes/wrap/overflow. No MCU timing claims.");
    return 0;
}
'''
path = OUT / 'metrics_rx_test.c'
path.write_text(prefix + clock + '\n' + control_clock + '\n' + tick + '\n' + rx + '\n' + take + '\n' + rx_count + '\n' + test)
command = [os.environ.get('HOST_CC', 'gcc'), '-std=c11', '-O1', '-Wall', '-Wextra', '-Werror',
           '-Ifirmware/Contracts', str(path), '-o', str(OUT / 'metrics-rx')]
for args in (command, [str(OUT / 'metrics-rx')]):
    result = subprocess.run(args, cwd=ROOT, capture_output=True, text=True, timeout=20)
    if result.returncode:
        raise SystemExit(result.stdout + result.stderr)
    if result.stdout:
        print(result.stdout, end='')
