"""Check production probe logic on correct and deliberately broken host models.

These models are test fixtures, not the Wokwi implementation or MCU results.
"""
from pathlib import Path
import json
import subprocess

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/host-mask-probe';OUT.mkdir(parents=True,exist_ok=True)
source=(ROOT/'tests/mcu/mask_probe.c').read_text()
def function(signature):
    start=source.index(signature);end=source.index('{',start)+1;depth=1
    while depth:
        depth+=(source[end]=='{')-(source[end]=='}');end+=1
    return source[start:end]

prefix=r'''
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
'''
bodies='\n'.join(function(name) for name in [
    'static void entered(', 'static void target_entered(', 'void PendSV_Handler(',
    'void USART2_IRQHandler(', 'void SysTick_Handler(', 'static void one(',
    'static void nested_one(', '__attribute__((noinline,used)) void probe_matrix('])
bodies=bodies.replace('(volatile uint32_t *)UINT32_C(0xe000ed20)','(&fake_shpr3)')
main=r'''
int main(int argc,char **argv) {
 if(argc>1) { broken_mask=argv[1][0]=='m';broken_priority=argv[1][0]=='p';broken_restore=argv[1][0]=='r'; }
 probe_matrix();control=2;probe_matrix();
 printf("MASK_SUMMARY cases=%u failed=%u\nNEST_SUMMARY cases=%u failed=%u\n",tests,failures,nested_tests,nested_failures);
 return 0;
}
'''
(OUT/'probe-model.c').write_text(prefix+bodies+main)
subprocess.run(['gcc','-std=c11','-O1','-Wall','-Wextra','-Werror',str(OUT/'probe-model.c'),'-o',str(OUT/'probe-model')],check=True)
for name,args,mask_fail,nest_fail in [('valid',[],0,0),('broken-mask',['mask'],36,4),('broken-priority',['priority'],0,8),('broken-restore',['restore'],36,4)]:
    output=subprocess.check_output([str(OUT/'probe-model'),*args],text=True)
    (OUT/(name+'.log')).write_text(output)
    assert output.count('MASK_CASE ')==36 and output.count('NEST_CASE ')==12
    assert f'MASK_SUMMARY cases=36 failed={mask_fail}' in output
    assert f'NEST_SUMMARY cases=12 failed={nest_fail}' in output
    print(name+' HOST_PROBE_LOGIC PASS')
(OUT/'result.json').write_text(json.dumps({'domain':'HOST_MODEL_NOT_MCU','status':'PASS',
    'checks':['correct behavior accepted','masked IRQ delivery rejected','wrong ISR preemption order rejected'],
    'Wokwi_probe_measured':False},indent=2)+'\n')
