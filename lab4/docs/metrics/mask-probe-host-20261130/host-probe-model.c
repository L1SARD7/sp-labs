
#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>
static bool broken_mask,broken_priority,broken_restore;
static unsigned mask,control,active_priority=4,ipsr;
static unsigned prio[3]={0,0,0};
static bool pending[3];
static volatile bool probing=true,nested,nested_tick;
static volatile uint32_t arrivals,handler_mask,handler_ipsr;
static uint32_t tests,failures,nested_tests,nested_failures;
static volatile uint32_t nested_stage,nested_count,nested_masked,
 nested_before_return,nested_source_ipsr,nested_handler_mask;
static volatile uint32_t fake_shpr3;
static struct { volatile uint32_t CR1,ISR; } uart={.ISR=64};
static struct { volatile uint32_t ICSR; } scb;
#define USART2 (&uart)
#define SCB (&scb)
#define USART_CR1_TXEIE_TXFNFIE 128U
#define USART_CR1_TCIE 64U
#define USART_ISR_TC 64U
#define SCB_ICSR_PENDSVCLR_Msk (1U<<27)
#define SCB_ICSR_PENDSTCLR_Msk (1U<<25)
#define SCB_ICSR_PENDSVSET_Msk (1U<<28)
#define SCB_ICSR_PENDSTSET_Msk (1U<<26)
typedef int IRQn_Type;
enum { USART2_IRQn=28,PendSV_IRQn=-2,SysTick_IRQn=-1 };
void USART2_IRQHandler(void);void PendSV_Handler(void);void SysTick_Handler(void);
static void dispatch(void) {
 for(;;) {
  uint32_t value=scb.ICSR;scb.ICSR=0;
  if(value&SCB_ICSR_PENDSVCLR_Msk)pending[1]=false;
  if(value&SCB_ICSR_PENDSTCLR_Msk)pending[2]=false;
  if(value&SCB_ICSR_PENDSVSET_Msk)pending[1]=true;
  if(value&SCB_ICSR_PENDSTSET_Msk)pending[2]=true;
  if(uart.CR1&USART_CR1_TXEIE_TXFNFIE)pending[0]=true;
  if(mask && !broken_mask)return;
  int selected=-1;
  for(int i=0;i<3;i++)if(pending[i] &&
    (prio[i]<active_priority || broken_priority) &&
    (selected<0 || prio[i]<prio[selected]))selected=i;
  if(selected<0)return;
  unsigned old_priority=active_priority,old_ipsr=ipsr;
  pending[selected]=false;active_priority=prio[selected];
  ipsr=selected==0 ? 44 : selected==1 ? 14 : 15;
  if(selected==0)USART2_IRQHandler();else if(selected==1)PendSV_Handler();else SysTick_Handler();
  active_priority=old_priority;ipsr=old_ipsr;
 }
}
static int index_of(int irq) { return irq==28 ? 0 : irq==-2 ? 1 : 2; }
static void NVIC_ClearPendingIRQ(int irq) { pending[index_of(irq)]=false; }
static void NVIC_SetPendingIRQ(int irq) { pending[index_of(irq)]=true; }
static void NVIC_SetPriority(int irq,unsigned p) { prio[index_of(irq)]=p; }
static void __disable_irq(void) { mask=1; }
static void __enable_irq(void) { mask=0;dispatch(); }
static void __set_PRIMASK(uint32_t m) { mask=broken_restore ? 0 : (m&1);dispatch(); }
static uint32_t __get_PRIMASK(void) { return mask; }
static uint32_t __get_CONTROL(void) { return control; }
static uint32_t __get_IPSR(void) { return ipsr; }
static void HAL_IncTick(void) {}
#define __DMB() dispatch()
#define __DSB() dispatch()
#define __ISB() dispatch()
#define __NOP() dispatch()
static void put(const char *s) { fputs(s,stdout); }
static void field(const char *s,uint32_t n) { printf("%s%u",s,n); }
enum { UART_SOFT, UART_HARDWARE, PENDSV_SOFT, SYSTICK_SOFT };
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
        volatile uint32_t *shpr3=(&fake_shpr3);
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
        volatile uint32_t *shpr3=(&fake_shpr3);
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
int main(int argc,char **argv) {
 if(argc>1) { broken_mask=argv[1][0]=='m';broken_priority=argv[1][0]=='p';broken_restore=argv[1][0]=='r'; }
 probe_matrix();control=2;probe_matrix();
 printf("MASK_SUMMARY cases=%u failed=%u\nNEST_SUMMARY cases=%u failed=%u\n",tests,failures,nested_tests,nested_failures);
 return 0;
}
