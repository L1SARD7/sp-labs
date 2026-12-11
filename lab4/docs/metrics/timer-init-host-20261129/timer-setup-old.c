#include <stdint.h>
#include <assert.h>
#include <stdio.h>
typedef struct { uint32_t CTRL,LOAD,VAL; } FakeSysTick;
static FakeSysTick tick;
#define SysTick (&tick)
#define SysTick_CTRL_CLKSOURCE_Msk 4U
#define SysTick_CTRL_TICKINT_Msk 2U
#define SysTick_CTRL_ENABLE_Msk 1U
#define SysTick_IRQn (-1)
static uint32_t priority_word, priority_writes;
uint32_t SystemCoreClock=48000000;
void HAL_NVIC_SetPriority(int irq,uint32_t p,uint32_t sub) {
 (void)irq;(void)sub;priority_word=(priority_word&0x00ffffffU)|((p<<6)<<24);++priority_writes;
}
/* Regression fixture: exact src-1b3388997485 timer setup. */
void vPortSetupTimerInterrupt(void) {
    /* Retain the ARM_CM0 port's lowest priority, alongside PendSV. */
    HAL_NVIC_SetPriority(SysTick_IRQn,3,0);
    SysTick->LOAD=SystemCoreClock/1000-1;
    SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_TICKINT_Msk|SysTick_CTRL_ENABLE_Msk;
}
int main(void) {
 uint32_t setups[]={0xffff0000U,0xc0c00000U};
 for(unsigned i=0;i<2;++i) {
  priority_word=setups[i];priority_writes=0;tick.CTRL=0;tick.LOAD=123;tick.VAL=456;
  vPortSetupTimerInterrupt();
  assert(priority_word==setups[i] && priority_writes==0);
  assert(tick.LOAD==47999 && tick.CTRL==7 && tick.VAL==456);
 }
 puts("HOST_TIMER_SETUP PASS: exact production function preserves both port-priority encodings and VAL, sets 1kHz LOAD/CTRL.");
}
