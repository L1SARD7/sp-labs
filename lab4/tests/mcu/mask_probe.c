/* Architectural diagnostic only: no FreeRTOS, recorder or custom IRQ drivers. */
#include "stm32c0xx_hal.h"
#include <stdbool.h>
#include <stdint.h>

#ifndef PROBE_BUILD_ID
#define PROBE_BUILD_ID "unidentified"
#endif
static volatile bool probing;
static volatile uint32_t arrivals, handler_mask, handler_ipsr;
static uint32_t tests, failures, psp_stack[192] __attribute__((aligned(8),used));
static volatile bool nested, nested_tick;
static volatile uint32_t nested_stage, nested_count, nested_masked,
    nested_before_return, nested_source_ipsr, nested_handler_mask;
static uint32_t nested_tests,nested_failures;

static void entered(void) {
    handler_mask=__get_PRIMASK();
    handler_ipsr=__get_IPSR();
    ++arrivals;
}
static void target_entered(void) {
    if(nested) { ++nested_count;nested_handler_mask=__get_PRIMASK(); }
    else entered();
}
void PendSV_Handler(void) { target_entered(); }
void USART2_IRQHandler(void) {
    USART2->CR1 &= ~(USART_CR1_TXEIE_TXFNFIE|USART_CR1_TCIE);
    if(nested) {
        nested_stage=1;
        __disable_irq();
        __set_PRIMASK(__get_PRIMASK());
        SCB->ICSR=nested_tick ? SCB_ICSR_PENDSTSET_Msk : SCB_ICSR_PENDSVSET_Msk;
        __DSB();__ISB();
        for(volatile unsigned i=0;i<128;i++)__NOP();
        nested_masked=nested_count;
        __enable_irq();__ISB();
        for(volatile unsigned i=0;i<128;i++)__NOP();
        nested_before_return=nested_count;
        nested_source_ipsr=__get_IPSR();
        nested_stage=2;
    } else entered();
}
void SysTick_Handler(void) {
    if(probing) target_entered(); else HAL_IncTick();
}

static void put(const char *text) {
    while(*text) {
        while(!(USART2->ISR&USART_ISR_TXE_TXFNF)) {}
        USART2->TDR=(uint8_t)*text++;
    }
}
static void number(uint32_t value) {
    char digits[10];unsigned n=0;
    do { digits[n++]=(char)('0'+value%10);value/=10; } while(value);
    while(n) { char byte[2]={digits[--n],0};put(byte); }
}
static void field(const char *key,uint32_t value) { put(key);number(value); }

static bool clock_and_uart(void) {
    HAL_Init();
    RCC_OscInitTypeDef osc={.OscillatorType=RCC_OSCILLATORTYPE_HSI,
        .HSIState=RCC_HSI_ON,.HSIDiv=RCC_HSI_DIV1,
        .HSICalibrationValue=RCC_HSICALIBRATION_DEFAULT};
    RCC_ClkInitTypeDef clk={.ClockType=RCC_CLOCKTYPE_SYSCLK|RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_PCLK1,
        .SYSCLKSource=RCC_SYSCLKSOURCE_HSI,.SYSCLKDivider=RCC_SYSCLK_DIV1,
        .AHBCLKDivider=RCC_HCLK_DIV1,.APB1CLKDivider=RCC_APB1_DIV1};
    bool ok=HAL_RCC_OscConfig(&osc)==HAL_OK && HAL_RCC_ClockConfig(&clk,FLASH_LATENCY_1)==HAL_OK;
    __HAL_RCC_GPIOA_CLK_ENABLE();
    __HAL_RCC_USART2_CLK_ENABLE();
    GPIOA->MODER=(GPIOA->MODER&~(3U<<4))|(2U<<4);
    GPIOA->AFR[0]=(GPIOA->AFR[0]&~(15U<<8))|(1U<<8);
    USART2->CR1=0;USART2->CR2=0;USART2->CR3=0;
    USART2->BRR=(SystemCoreClock+57600U)/115200U;
    USART2->CR1=USART_CR1_UE|USART_CR1_TE;
    SysTick->CTRL=0;
    probing=true;
    NVIC_EnableIRQ(USART2_IRQn);
    return ok;
}

enum { UART_SOFT, UART_HARDWARE, PENDSV_SOFT, SYSTICK_SOFT };
static void one(unsigned kind,unsigned priority,bool raw_ff) {
    /* Ensure TXE is already asserted before enabling its hardware IRQ under
     * the mask; a byte still shifting must not postpone the test to unmask. */
    if(kind==UART_HARDWARE) while(!(USART2->ISR&USART_ISR_TC)) {}
    __disable_irq();
    USART2->CR1 &= ~(USART_CR1_TXEIE_TXFNFIE|USART_CR1_TCIE);
    NVIC_ClearPendingIRQ(USART2_IRQn);
    SCB->ICSR=SCB_ICSR_PENDSVCLR_Msk|SCB_ICSR_PENDSTCLR_Msk;
    IRQn_Type irq=kind<=UART_HARDWARE ? USART2_IRQn : kind==PENDSV_SOFT ? PendSV_IRQn : SysTick_IRQn;
    NVIC_SetPriority(irq,priority);
    if(raw_ff) {
        volatile uint32_t *shpr3=(volatile uint32_t *)UINT32_C(0xe000ed20);
        uint32_t bits=kind==PENDSV_SOFT ? UINT32_C(0x00ff0000) : UINT32_C(0xff000000);
        *shpr3 |= bits;
    }
    arrivals=0;handler_mask=99;handler_ipsr=99;
    /* Match the application's save/restore path as well as CPSID/CPSIE. */
    __set_PRIMASK(__get_PRIMASK());
    __DMB();
    if(kind==UART_SOFT) NVIC_SetPendingIRQ(USART2_IRQn);
    else if(kind==UART_HARDWARE) USART2->CR1 |= USART_CR1_TXEIE_TXFNFIE;
    else SCB->ICSR=kind==PENDSV_SOFT ? SCB_ICSR_PENDSVSET_Msk : SCB_ICSR_PENDSTSET_Msk;
    __DSB();__ISB();
    for(volatile unsigned i=0;i<128;i++) __NOP();
    uint32_t masked=arrivals,mask=__get_PRIMASK();
    __set_PRIMASK(0);__ISB();
    for(volatile unsigned i=0;i<100000 && arrivals==0;i++) __NOP();
    __disable_irq();
    uint32_t released=arrivals,hm=handler_mask,hi=handler_ipsr;
    USART2->CR1 &= ~(USART_CR1_TXEIE_TXFNFIE|USART_CR1_TCIE);
    NVIC_ClearPendingIRQ(USART2_IRQn);
    SCB->ICSR=SCB_ICSR_PENDSVCLR_Msk|SCB_ICSR_PENDSTCLR_Msk;
    __enable_irq();
    bool ok=mask==1 && masked==0 && released==1 && hm==0 && hi==(uint32_t)((int)irq+16);
    ++tests;if(!ok)++failures;
    put("MASK_CASE kind=");
    put(kind==UART_SOFT ? "uart_sw" : kind==UART_HARDWARE ? "uart_hw" : kind==PENDSV_SOFT ? "pendsv" : "systick");
    field(" thread_psp=",(__get_CONTROL()>>1)&1);
    field(" priority=",priority);field(" raw_ff=",raw_ff);
    field(" primask=",mask);field(" while_masked=",masked);field(" after_release=",released);
    field(" handler_primask=",hm);field(" handler_ipsr=",hi);
    put(ok ? " result=PASS\r\n" : " result=FAIL\r\n");
}

static void nested_one(bool tick,unsigned arrangement) {
    __disable_irq();
    SCB->ICSR=SCB_ICSR_PENDSVCLR_Msk|SCB_ICSR_PENDSTCLR_Msk;
    NVIC_ClearPendingIRQ(USART2_IRQn);
    bool higher=arrangement==2;
    NVIC_SetPriority(USART2_IRQn,higher ? 3 : 1);
    IRQn_Type target=tick ? SysTick_IRQn : PendSV_IRQn;
    NVIC_SetPriority(target,higher ? 1 : 3);
    if(arrangement==1) {
        volatile uint32_t *shpr3=(volatile uint32_t *)UINT32_C(0xe000ed20);
        *shpr3 |= tick ? UINT32_C(0xff000000) : UINT32_C(0x00ff0000);
    }
    nested_tick=tick;nested_stage=0;nested_count=0;nested_masked=99;
    nested_before_return=99;nested_source_ipsr=99;nested_handler_mask=99;
    nested=true;
    NVIC_SetPendingIRQ(USART2_IRQn);
    __enable_irq();__ISB();
    for(volatile unsigned i=0;i<100000 && (nested_stage!=2 || nested_count==0);i++)__NOP();
    __disable_irq();
    uint32_t count=nested_count,masked=nested_masked,before=nested_before_return;
    uint32_t source=nested_source_ipsr,hm=nested_handler_mask,stage=nested_stage;
    nested=false;
    SCB->ICSR=SCB_ICSR_PENDSVCLR_Msk|SCB_ICSR_PENDSTCLR_Msk;
    NVIC_ClearPendingIRQ(USART2_IRQn);
    __enable_irq();
    bool ok=stage==2 && count==1 && masked==0 && before==(higher ? 1U : 0U) && source==44 && hm==0;
    ++nested_tests;if(!ok)++nested_failures;
    put("NEST_CASE target=");put(tick ? "systick" : "pendsv");
    field(" thread_psp=",(__get_CONTROL()>>1)&1);field(" arrangement=",arrangement);
    field(" while_masked=",masked);field(" before_uart_return=",before);
    field(" target_total=",count);field(" uart_ipsr=",source);field(" target_primask=",hm);
    put(ok ? " result=PASS\r\n" : " result=FAIL\r\n");
}

__attribute__((noinline,used)) void probe_matrix(void) {
    for(unsigned kind=0;kind<4;kind++)
        for(unsigned priority=0;priority<4;priority++) one(kind,priority,false);
    one(PENDSV_SOFT,3,true);one(SYSTICK_SOFT,3,true);
    for(unsigned target=0;target<2;target++)
        for(unsigned arrangement=0;arrangement<3;arrangement++) nested_one(target,arrangement);
}

/* Exercise the same interrupt mask in Thread/PSP mode as a task, while
 * exception handlers retain a separate MSP. No context-switching RTOS runs. */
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
        "bl probe_matrix\n"
        "movs r0,#0\n"
        "msr control,r0\n"
        "isb\n"
        "msr msp,r4\n"
        "pop {r4,pc}\n" ::: "memory");
}

int main(void) {
    bool clock_ok=clock_and_uart();
    put("MASK_PROBE build=" PROBE_BUILD_ID " kernel=NONE domain=Wokwi\r\n");
    field("MASK_CLOCK cpu_hz=",SystemCoreClock);field(" setup_ok=",clock_ok);put("\r\n");
    if(!clock_ok || SystemCoreClock!=48000000U) ++failures;
    probe_matrix();matrix_on_psp();
    field("MASK_SUMMARY cases=",tests);field(" failed=",failures);put("\r\n");
    field("NEST_SUMMARY cases=",nested_tests);field(" failed=",nested_failures);put("\r\nEND_MASK_PROBE\r\n");
    while(!(USART2->ISR&USART_ISR_TC)) {}
    __disable_irq();for(;;)__NOP();
}
