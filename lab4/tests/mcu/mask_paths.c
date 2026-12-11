/* Isolated architecture/capability capture, never a FreeRTOS baseline. */
#include "stm32c0xx_hal.h"
#include <stdbool.h>
#include <stdint.h>

#ifndef PROBE_BUILD_ID
#define PROBE_BUILD_ID "unidentified"
#endif
enum { UART_SW, UART_HW, PENDSV, TICK_HW, TIMER_SW };
enum { SET_CPS, SET_MSR, SET_ROUNDTRIP };
static volatile bool probing, guard;
static volatile uint32_t arrivals, handler_mask, handler_ipsr, deferred;
static uint32_t path_cases, path_failed, gate_cases, gate_failed, guard_cases, guard_failed;
static uint32_t psp_stack[192] __attribute__((aligned(8),used));
static const char *const kinds[]={"uart_sw","uart_hw","pendsv","systick_hw","tim17_sw"};
static const char *const setters[]={"cps","msr","roundtrip"};

static void entered(void) {
    handler_mask=__get_PRIMASK();handler_ipsr=__get_IPSR();++arrivals;
}
void PendSV_Handler(void) {
    if(guard && __get_PRIMASK()) { ++deferred;return; }
    entered();
}
void USART2_IRQHandler(void) {
    USART2->CR1 &= ~(USART_CR1_TXEIE_TXFNFIE|USART_CR1_TCIE);
    entered();
}
void TIM17_IRQHandler(void) { entered(); }
void SysTick_Handler(void) {
    if(probing) { SysTick->CTRL=0;entered(); } else HAL_IncTick();
}
static void put(const char *s) {
    while(*s) {
        while(!(USART2->ISR&USART_ISR_TXE_TXFNF)) {}
        USART2->TDR=(uint8_t)*s++;
    }
}
static void number(uint32_t v) {
    char digits[10];unsigned n=0;
    do { digits[n++]=(char)('0'+v%10);v/=10; } while(v);
    while(n) { char byte[2]={digits[--n],0};put(byte); }
}
static void field(const char *s,uint32_t v) { put(s);number(v); }
static void pause_short(void) { for(volatile unsigned i=0;i<128;i++)__NOP(); }
static void await_arrival(void) {
    for(volatile unsigned i=0;i<100000 && !arrivals;i++)__NOP();
}
static IRQn_Type irq_for(unsigned kind) {
    return kind<=UART_HW ? USART2_IRQn : kind==PENDSV ? PendSV_IRQn :
        kind==TICK_HW ? SysTick_IRQn : TIM17_IRQn;
}
static void reset_source(void) {
    SysTick->CTRL=0;
    USART2->CR1 &= ~(USART_CR1_TXEIE_TXFNFIE|USART_CR1_TCIE);
    NVIC_DisableIRQ(USART2_IRQn);NVIC_DisableIRQ(TIM17_IRQn);
    NVIC_ClearPendingIRQ(USART2_IRQn);NVIC_ClearPendingIRQ(TIM17_IRQn);
    SCB->ICSR=SCB_ICSR_PENDSVCLR_Msk|SCB_ICSR_PENDSTCLR_Msk;
    __enable_irq();__DSB();__ISB();
    arrivals=0;handler_mask=99;handler_ipsr=99;deferred=0;guard=false;
}
static void configure(unsigned kind) {
    reset_source();
    NVIC_SetPriority(irq_for(kind),kind<=UART_HW ? 1U : 3U);
    if(kind<=UART_HW) {
        while(!(USART2->ISR&USART_ISR_TC)) {}
        NVIC_EnableIRQ(USART2_IRQn);
    } else if(kind==TIMER_SW) NVIC_EnableIRQ(TIM17_IRQn);
    if(kind==TICK_HW) { SysTick->LOAD=47999U;SysTick->VAL=0; }
}
static void trigger(unsigned kind) {
    if(kind==UART_SW) NVIC_SetPendingIRQ(USART2_IRQn);
    else if(kind==UART_HW) USART2->CR1 |= USART_CR1_TXEIE_TXFNFIE;
    else if(kind==PENDSV) SCB->ICSR=SCB_ICSR_PENDSVSET_Msk;
    else if(kind==TIMER_SW) NVIC_SetPendingIRQ(TIM17_IRQn);
    else SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_TICKINT_Msk|SysTick_CTRL_ENABLE_Msk;
    __DSB();__ISB();
}
/* This loop measures the timer source, not its interrupt: COUNTFLAG can rise
 * with TICKINT clear or PRIMASK set. Reading CTRL is deliberately confined to
 * the probe, which has no shared epoch, HAL tick consumers or RTOS timers. */
static bool observe_source(unsigned kind) {
    if(kind!=TICK_HW) { pause_short();return true; }
    for(volatile unsigned i=0;i<100000;i++) {
        if(arrivals || (SysTick->CTRL&SysTick_CTRL_COUNTFLAG_Msk)) return true;
    }
    return false;
}
__attribute__((noinline)) static void set_mask(unsigned method) {
    if(method==SET_MSR) __set_PRIMASK(1);
    else {
        __disable_irq();
        if(method==SET_ROUNDTRIP) __set_PRIMASK(__get_PRIMASK());
    }
    __DSB();__ISB();
}
__attribute__((noinline)) static void release_mask(bool msr) {
    if(msr) __set_PRIMASK(0);else __enable_irq();
    __DSB();__ISB();
}
static void path_one(unsigned kind,unsigned method,bool msr_release) {
    configure(kind);set_mask(method);
    const uint32_t initial=__get_PRIMASK(),control=__get_CONTROL(),ipsr=__get_IPSR();
    trigger(kind);
    const bool source_seen=observe_source(kind);
    const uint32_t masked=arrivals,mask=__get_PRIMASK();
    release_mask(msr_release);await_arrival();
    const uint32_t released=arrivals,hm=handler_mask,hi=handler_ipsr,after=__get_PRIMASK();
    reset_source();
    const bool ok=source_seen && initial==1 && mask==1 && after==0 &&
        (control&1U)==0 && ipsr==0 && masked==0 && released==1 && hm==0 &&
        hi==(uint32_t)((int)irq_for(kind)+16);
    ++path_cases;if(!ok)++path_failed;
    put("PATH_CASE kind=");put(kinds[kind]);put(" set=");put(setters[method]);
    put(" release=");put(msr_release ? "msr" : "cps");
    field(" thread_psp=",(control>>1)&1);field(" control=",control);field(" thread_ipsr=",ipsr);
    field(" mask_before=",initial);field(" mask_held=",mask);field(" mask_after=",after);
    field(" source_seen=",source_seen);field(" while_masked=",masked);field(" after_release=",released);
    field(" handler_primask=",hm);field(" handler_ipsr=",hi);
    put(ok ? " result=PASS\r\n" : " result=FAIL\r\n");
}
static void gate_one(unsigned kind) {
    configure(kind);
    if(kind==TICK_HW) {
        SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_ENABLE_Msk;
    } else { NVIC_DisableIRQ(irq_for(kind));trigger(kind); }
    const bool source_seen=observe_source(kind);
    const uint32_t masked=arrivals,mask=__get_PRIMASK();
    if(kind==TICK_HW) {
        /* Wait for a fresh physical overflow after enabling TICKINT; no
         * assumption that a software PENDSTSET request is supported. */
        SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_TICKINT_Msk|SysTick_CTRL_ENABLE_Msk;
    } else NVIC_EnableIRQ(irq_for(kind));
    __DSB();__ISB();await_arrival();
    const uint32_t released=arrivals,hm=handler_mask,hi=handler_ipsr;
    const uint32_t control=__get_CONTROL();
    reset_source();
    const bool ok=source_seen && mask==0 && masked==0 && released==1 && hm==0 &&
        hi==(uint32_t)((int)irq_for(kind)+16);
    ++gate_cases;if(!ok)++gate_failed;
    put("GATE_CASE kind=");put(kinds[kind]);field(" thread_psp=",(control>>1)&1);
    field(" primask=",mask);field(" source_seen=",source_seen);
    field(" while_gated=",masked);field(" after_release=",released);
    field(" handler_primask=",hm);field(" handler_ipsr=",hi);
    put(ok ? " result=PASS\r\n" : " result=FAIL\r\n");
}
static void guard_one(void) {
    configure(PENDSV);guard=true;__disable_irq();trigger(PENDSV);pause_short();
    const uint32_t masked=arrivals,held=deferred,mask=__get_PRIMASK();
    __enable_irq();__ISB();
    if(deferred) SCB->ICSR=SCB_ICSR_PENDSVSET_Msk;
    __DSB();__ISB();await_arrival();
    const uint32_t total=arrivals,hm=handler_mask,hi=handler_ipsr,control=__get_CONTROL();
    reset_source();
    const bool ok=mask==1 && masked==0 && total==1 && hm==0 && hi==14;
    ++guard_cases;if(!ok)++guard_failed;
    put("GUARD_CASE kind=pendsv");field(" thread_psp=",(control>>1)&1);
    field(" primask=",mask);field(" work_while_masked=",masked);field(" deferred=",held);
    field(" after_release=",total);field(" handler_primask=",hm);field(" handler_ipsr=",hi);
    put(ok ? " result=PASS\r\n" : " result=FAIL\r\n");
}
__attribute__((noinline,used)) void paths_matrix(void) {
    for(unsigned kind=0;kind<4;kind++)
        for(unsigned method=0;method<3;method++)
            for(unsigned release=0;release<2;release++) path_one(kind,method,release!=0);
    gate_one(UART_SW);gate_one(UART_HW);gate_one(TICK_HW);gate_one(TIMER_SW);guard_one();
}
__attribute__((naked,noinline)) static void matrix_on_psp(void) {
    __asm volatile(
        ".syntax unified\n"
        "push {r4,lr}\n"
        "mrs r4,msp\n"
        "ldr r0,=psp_stack\n"
        "movs r1,#192\n"
        "lsls r1,r1,#2\n"
        "adds r0,r0,r1\n"
        "msr psp,r0\n"
        "movs r0,#2\n"
        "msr control,r0\n"
        "isb\n"
        "bl paths_matrix\n"
        "movs r0,#0\n"
        "msr control,r0\n"
        "isb\n"
        "msr msp,r4\n"
        "pop {r4,pc}\n" ::: "memory");
}
static bool setup(void) {
    HAL_Init();
    RCC_OscInitTypeDef osc={.OscillatorType=RCC_OSCILLATORTYPE_HSI,.HSIState=RCC_HSI_ON,
        .HSIDiv=RCC_HSI_DIV1,.HSICalibrationValue=RCC_HSICALIBRATION_DEFAULT};
    RCC_ClkInitTypeDef clk={.ClockType=RCC_CLOCKTYPE_SYSCLK|RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_PCLK1,
        .SYSCLKSource=RCC_SYSCLKSOURCE_HSI,.SYSCLKDivider=RCC_SYSCLK_DIV1,
        .AHBCLKDivider=RCC_HCLK_DIV1,.APB1CLKDivider=RCC_APB1_DIV1};
    bool ok=HAL_RCC_OscConfig(&osc)==HAL_OK && HAL_RCC_ClockConfig(&clk,FLASH_LATENCY_1)==HAL_OK;
    __HAL_RCC_GPIOA_CLK_ENABLE();__HAL_RCC_USART2_CLK_ENABLE();
    GPIOA->MODER=(GPIOA->MODER&~(3U<<4))|(2U<<4);
    GPIOA->AFR[0]=(GPIOA->AFR[0]&~(15U<<8))|(1U<<8);
    USART2->CR1=0;USART2->CR2=0;USART2->CR3=0;
    USART2->BRR=(SystemCoreClock+57600U)/115200U;
    USART2->CR1=USART_CR1_UE|USART_CR1_TE;
    SysTick->CTRL=0;probing=true;reset_source();
    return ok;
}
int main(void) {
    const bool clock_ok=setup();
    put("MASK_PATHS build=" PROBE_BUILD_ID " kernel=NONE protocol=paths-v1 domain=Wokwi\r\n");
    field("PATH_CLOCK cpu_hz=",SystemCoreClock);field(" setup_ok=",clock_ok);put("\r\n");
    if(clock_ok && SystemCoreClock==48000000U) { paths_matrix();matrix_on_psp(); }
    field("PATH_SUMMARY cases=",path_cases);field(" failed=",path_failed);put("\r\n");
    field("GATE_SUMMARY cases=",gate_cases);field(" failed=",gate_failed);put("\r\n");
    field("GUARD_SUMMARY cases=",guard_cases);field(" failed=",guard_failed);
    put("\r\nEND_MASK_PATHS\r\n");
    while(!(USART2->ISR&USART_ISR_TC)) {}
    reset_source();__disable_irq();for(;;)__NOP();
}
