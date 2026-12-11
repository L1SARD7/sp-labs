"""Exercise the actual mask-path capture on independent host fault models.

Peripheral timing here is a test fixture, never a Wokwi/MCU measurement.
"""
from pathlib import Path
import json
import subprocess

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/host-mask-paths';OUT.mkdir(parents=True,exist_ok=True)
source=(ROOT/'tests/mcu/mask_paths.c').read_text()
def function(signature):
    start=source.index(signature);end=source.index('{',start)+1;depth=1
    while depth:
        depth+=(source[end]=='{')-(source[end]=='}');end+=1
    return source[start:end]

prefix=r'''
#include <stdio.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>
static unsigned mask,control,ipsr,timer_phase;
static bool effective_mask,broken_mask,broken_cps,broken_msr,broken_gate;
static bool pending[4],enabled[4]={false,false,true,true};
static unsigned priority[4];
static struct { uint32_t CR1,ISR; } uart={.ISR=64};
static struct { uint32_t ICSR; } scb;
static struct { uint32_t CTRL,LOAD,VAL; } systick;
#define USART2 (&uart)
#define SCB (&scb)
#define SysTick (&systick)
#define USART_CR1_TXEIE_TXFNFIE 128U
#define USART_CR1_TCIE 64U
#define USART_ISR_TC 64U
#define SCB_ICSR_PENDSVCLR_Msk (1U<<27)
#define SCB_ICSR_PENDSTCLR_Msk (1U<<25)
#define SCB_ICSR_PENDSVSET_Msk (1U<<28)
#define SysTick_CTRL_COUNTFLAG_Msk (1U<<16)
#define SysTick_CTRL_ENABLE_Msk 1U
#define SysTick_CTRL_TICKINT_Msk 2U
#define SysTick_CTRL_CLKSOURCE_Msk 4U
typedef int IRQn_Type;
enum { USART2_IRQn=28,TIM17_IRQn=22,PendSV_IRQn=-2,SysTick_IRQn=-1 };
void USART2_IRQHandler(void);void TIM17_IRQHandler(void);
void PendSV_Handler(void);void SysTick_Handler(void);
static int index_of(int irq) { return irq==28 ? 0 : irq==22 ? 1 : irq==-2 ? 2 : 3; }
static void dispatch(void) {
 uint32_t v=scb.ICSR;scb.ICSR=0;
 if(v&SCB_ICSR_PENDSVCLR_Msk)pending[2]=false;
 if(v&SCB_ICSR_PENDSTCLR_Msk)pending[3]=false;
 if(v&SCB_ICSR_PENDSVSET_Msk)pending[2]=true;
 if(uart.CR1&USART_CR1_TXEIE_TXFNFIE)pending[0]=true;
 if(systick.CTRL&1U) {
  if(++timer_phase>=32) {
   timer_phase=0;systick.CTRL|=SysTick_CTRL_COUNTFLAG_Msk;
   if((systick.CTRL&2U)||broken_gate)pending[3]=true;
  }
 } else timer_phase=0;
 if(ipsr || (effective_mask && !broken_mask))return;
 for(int i=0;i<4;i++)if(pending[i] && (enabled[i]||broken_gate)) {
  pending[i]=false;ipsr=i==0 ? 44 : i==1 ? 38 : i==2 ? 14 : 15;
  if(i==0)USART2_IRQHandler();else if(i==1)TIM17_IRQHandler();
  else if(i==2)PendSV_Handler();else SysTick_Handler();
  ipsr=0;
 }
}
static uint32_t ctrl_read(void) {
 dispatch();uint32_t v=systick.CTRL;systick.CTRL&=~SysTick_CTRL_COUNTFLAG_Msk;return v;
}
static void NVIC_DisableIRQ(int irq) { enabled[index_of(irq)]=false; }
static void NVIC_EnableIRQ(int irq) { enabled[index_of(irq)]=true;dispatch(); }
static void NVIC_ClearPendingIRQ(int irq) { pending[index_of(irq)]=false; }
static void NVIC_SetPendingIRQ(int irq) { pending[index_of(irq)]=true;dispatch(); }
static void NVIC_SetPriority(int irq,unsigned p) { priority[index_of(irq)]=p; }
static void __disable_irq(void) { mask=1;effective_mask=!broken_cps;dispatch(); }
static void __enable_irq(void) { mask=0;effective_mask=false;dispatch(); }
static void __set_PRIMASK(uint32_t m) { mask=m&1;effective_mask=mask && !broken_msr;dispatch(); }
static uint32_t __get_PRIMASK(void) { return mask; }
static uint32_t __get_CONTROL(void) { return control; }
static uint32_t __get_IPSR(void) { return ipsr; }
static void HAL_IncTick(void) {}
#define __DSB() dispatch()
#define __ISB() dispatch()
#define __NOP() dispatch()
static void put(const char *s) { fputs(s,stdout); }
static void field(const char *s,uint32_t v) { printf("%s%u",s,v); }
'''
globals_part=source[source.index('enum { UART_SW'):source.index('static void entered(')]
globals_part=globals_part.replace('static volatile bool probing, guard;','static volatile bool probing=true, guard;')
globals_part=globals_part.replace('static uint32_t psp_stack[192] __attribute__((aligned(8),used));','')
bodies='\n'.join(function(sig) for sig in [
    'static void entered(', 'void PendSV_Handler(', 'void USART2_IRQHandler(',
    'void TIM17_IRQHandler(', 'void SysTick_Handler(', 'static void pause_short(',
    'static void await_arrival(', 'static IRQn_Type irq_for(', 'static void reset_source(',
    'static void configure(', 'static void trigger(', 'static bool observe_source(',
    '__attribute__((noinline)) static void set_mask(',
    '__attribute__((noinline)) static void release_mask(',
    'static void path_one(', 'static void gate_one(', 'static void guard_one(',
    '__attribute__((noinline,used)) void paths_matrix('])
bodies=bodies.replace('(SysTick->CTRL&SysTick_CTRL_COUNTFLAG_Msk)',
                      '(ctrl_read()&SysTick_CTRL_COUNTFLAG_Msk)')
main=r'''
int main(int argc,char **argv) {
 if(argc>1) { broken_mask=!strcmp(argv[1],"mask");broken_cps=!strcmp(argv[1],"cps");
  broken_msr=!strcmp(argv[1],"msr");broken_gate=!strcmp(argv[1],"gate"); }
 paths_matrix();control=2;paths_matrix();
 printf("PATH_SUMMARY cases=%u failed=%u\nGATE_SUMMARY cases=%u failed=%u\nGUARD_SUMMARY cases=%u failed=%u\n",
   path_cases,path_failed,gate_cases,gate_failed,guard_cases,guard_failed);
 return 0;
}
'''
(OUT/'paths-model.c').write_text(prefix+globals_part+bodies+main)
subprocess.run(['gcc','-std=c11','-O1','-Wall','-Wextra','-Werror',str(OUT/'paths-model.c'),
                '-o',str(OUT/'paths-model')],check=True)
checks=[]
for name,args,path_fail,gate_fail in [('valid',[],0,0),('broken-mask',['mask'],48,0),
    ('broken-cps',['cps'],16,0),('broken-msr',['msr'],32,0),('broken-gates',['gate'],0,8)]:
    output=subprocess.check_output([str(OUT/'paths-model'),*args],text=True)
    (OUT/(name+'.log')).write_text(output)
    assert output.count('PATH_CASE ')==48 and output.count('GATE_CASE ')==8
    assert output.count('GUARD_CASE ')==2
    for label,count,failed in [('PATH',48,path_fail),('GATE',8,gate_fail),('GUARD',2,0)]:
        assert f'{label}_SUMMARY cases={count} failed={failed}' in output,(name,label)
    checks.append({'model':name,'path_failed':path_fail,'gate_failed':gate_fail,'guard_failed':0})
    print(name+' HOST_PROBE_LOGIC PASS')
(OUT/'result.json').write_text(json.dumps({'domain':'HOST_MODEL_NOT_MCU','status':'PASS',
    'checks':checks,'Wokwi_probe_measured':False},indent=2)+'\n')
