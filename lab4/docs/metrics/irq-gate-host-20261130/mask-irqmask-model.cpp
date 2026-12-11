
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <csetjmp>
#include <initializer_list>
static uint32_t enabled,mask;
static unsigned active=4,uart_count,tick_count,switch_count;
static bool pending_uart,pending_tick,pending_switch,started,mid_update,selection_active;
static bool ignore_primask=true,broken_guard,request_wake,inject_selection_once;
static int injection;
static std::jmp_buf checkpoint;
static bool expected_assert;
static void pump();
static void inject(int point) {
 if(injection==point) { injection=0;pending_uart=true;request_wake=true;pump(); }
}
static void model_assert(bool ok) {
 if(!ok) { if(expected_assert)std::longjmp(checkpoint,1);assert(!"Unexpected configASSERT"); }
}
#define configASSERT(x) model_assert(bool(x))
struct SetReg {
 operator uint32_t() const { inject(3);return enabled; }
 void operator=(uint32_t v) { enabled|=v;inject(5);pump(); }
};
struct ClearReg {
 void operator=(uint32_t v) { enabled&=~v;inject(4);pump(); }
};
static struct { SetReg ISER[1];ClearReg ICER[1]; } nvic;
#define NVIC (&nvic)
struct PendingReg {
 void operator=(uint32_t v) { if(v&(1U<<28))pending_switch=true;pump(); }
};
static struct { PendingReg ICSR; } scb;
#define SCB (&scb)
#define SCB_ICSR_PENDSVSET_Msk (1U<<28)
static uint32_t __get_PRIMASK() { inject(1);return mask; }
static void __disable_irq() { mask=1;inject(2);pump(); }
static void __enable_irq() { mask=0;pump(); }
static void __set_PRIMASK(uint32_t v) { mask=v;inject(6);pump(); }
#define __DMB() pump()
#define __DSB() pump()
#define __ISB() pump()
void __wrap_vTaskSwitchContext();
uint32_t rtos_lock();
void rtos_unlock(uint32_t);
uint32_t __wrap_ulSetInterruptMask();
void __wrap_vClearInterruptMask(uint32_t);
extern volatile uint32_t lr4_port_nesting,lr4_pendsv_deferred;
static void real_switch() {
 assert(started && !mid_update && !selection_active && lr4_port_nesting==0);
 ++switch_count;selection_active=true;
 unsigned before=uart_count;
 if(inject_selection_once) { inject_selection_once=false;pending_uart=true;pump();assert(uart_count==before); }
 selection_active=false;
}
void __real_vTaskSwitchContext() { real_switch(); }
/* Fixture for the naked guard. The target ELF/vector/disassembly are audited
 * separately; this supplies the exception/priority rules to the C tests. */
static void pend_handler() {
 if(!broken_guard && (mask || lr4_port_nesting)) { lr4_pendsv_deferred=1;return; }
 assert(!mid_update);
 mask=1;__wrap_vTaskSwitchContext();mask=0;
}
static void uart_handler() {
 assert(started && !mid_update && !selection_active);
 ++uart_count;
 uint32_t state=__wrap_ulSetInterruptMask();
 if(request_wake) { request_wake=false;SCB->ICSR=SCB_ICSR_PENDSVSET_Msk; }
 __wrap_vClearInterruptMask(state);
}
static void pump() {
 for(unsigned tries=0;tries<40;tries++) {
  if(pending_uart && (enabled&(1U<<28)) && active>1 && (ignore_primask || !mask)) {
   unsigned prior=active;active=1;pending_uart=false;uart_handler();active=prior;
  } else if(pending_switch && active>3 && (ignore_primask || !mask)) {
   unsigned prior=active;active=3;pending_switch=false;pend_handler();active=prior;
  } else if(pending_tick && active>3 && !mask) {
   unsigned prior=active;active=3;pending_tick=false;++tick_count;
   if(started) { uint32_t state=__wrap_ulSetInterruptMask();__wrap_vClearInterruptMask(state); }
   else { uint32_t state=rtos_lock();rtos_unlock(state); }
   active=prior;
  } else return;
 }
 assert(!"Unexpected interrupt storm");
}
enum { MASK_SHIFT=31 };
#define IRQ_BITS UINT32_C(0x3fffffff)
#define BOOT_NESTING UINT32_C(0xaaaaaaaa)
/* Same pre-scheduler sentinel as the ARM_CM0 port. Enter/Exit interposition
 * owns this count; the upstream private count is initialized by its startup
 * and never used by a wrapped task critical section. */
volatile uint32_t lr4_port_nesting __attribute__((used,externally_visible))=BOOT_NESTING;
volatile uint32_t lr4_pendsv_deferred __attribute__((used,externally_visible));
static uint32_t held_irqs;

uint32_t rtos_lock(void) {
    const uint32_t mask=__get_PRIMASK();
    __disable_irq();
    const uint32_t enabled=NVIC->ISER[0]&IRQ_BITS;
    NVIC->ICER[0]=enabled;
    __DSB();__ISB();
    return enabled|(mask<<MASK_SHIFT);
}
void rtos_unlock(uint32_t state) {
    /* All protected writes are complete before a configurable IRQ can run.
     * Pending UART data is retained by the peripheral/NVIC while gated. */
    __DMB();
    NVIC->ISER[0]=state&IRQ_BITS;
    __set_PRIMASK(state>>MASK_SHIFT);
    __DSB();__ISB();
    if(!(state>>MASK_SHIFT) && !lr4_port_nesting && lr4_pendsv_deferred) {
        lr4_pendsv_deferred=0;
        SCB->ICSR=SCB_ICSR_PENDSVSET_Msk;
        __DSB();__ISB();
    }
}
/* The token is opaque to the kernel, which passes it back unchanged. Its
 * high bit is prior PRIMASK; low bits preserve enabled external IRQs. */
uint32_t __wrap_ulSetInterruptMask(void) { return rtos_lock(); }
void __wrap_vClearInterruptMask(uint32_t state) { rtos_unlock(state); }
void __wrap_vPortEnterCritical(void) {
    held_irqs|=rtos_lock()&IRQ_BITS;
    ++lr4_port_nesting;
    __DMB();
    /* Before the first task, SysTick only maintains HAL/SysTick64. Let that
     * clock advance during task creation; NVIC is gated and the nonzero boot
     * sentinel still defers PendSV. No kernel tick runs until started=true. */
    if(lr4_port_nesting&UINT32_C(0x80000000)) __enable_irq();
}
void __wrap_vPortExitCritical(void) {
    configASSERT(lr4_port_nesting);
    if(--lr4_port_nesting==0) {
        const uint32_t enabled=held_irqs;
        held_irqs=0;
        rtos_unlock(enabled);
    }
}
void rtos_mask_start(void) {
    /* Called once from the initialized first task, after SVC restored PSP.
     * Keep external IRQs and early PendSV away from bootstrap list updates. */
    (void)rtos_lock();
    configASSERT(lr4_port_nesting==BOOT_NESTING);
    const uint32_t enabled=held_irqs;
    held_irqs=0;
    lr4_port_nesting=0;
    rtos_unlock(enabled);
}
extern void __real_vTaskSwitchContext(void);
void __wrap_vTaskSwitchContext(void) {
    /* The stock PendSV's CPSID already protects the core tick; NVIC gating
     * additionally protects scheduler lists and the profiling callbacks. */
    const uint32_t state=rtos_lock();
    __real_vTaskSwitchContext();
    rtos_unlock(state);
}

static void reset(bool boot=false) {
 enabled=(1U<<28)|(1U<<7);mask=0;active=4;
 uart_count=tick_count=switch_count=0;
 pending_uart=pending_tick=pending_switch=false;
 mid_update=selection_active=request_wake=inject_selection_once=false;
 injection=0;expected_assert=false;
 lr4_port_nesting=boot ? BOOT_NESTING : 0;
 lr4_pendsv_deferred=0;held_irqs=0;started=!boot;
}
static void request_all() { pending_uart=pending_tick=pending_switch=true;pump(); }
__attribute__((noinline)) static void verify_stops() {
 reset();expected_assert=true;
 if(!setjmp(checkpoint)) { __wrap_vPortExitCritical();assert(!"Unbalanced exit accepted"); }
 reset(true);__wrap_vPortEnterCritical();expected_assert=true;
 if(!setjmp(checkpoint)) { rtos_mask_start();assert(!"Unbalanced bootstrap accepted"); }
}
int main(int argc,char **argv) {
 if(argc>1 && !std::strcmp(argv[1],"guard-disabled"))broken_guard=true;
 for(bool ignores: {false,true}) {
  ignore_primask=ignores;
  /* Bootstrap must not expose partially built queues or an unset PSP. */
  reset(true);
  for(unsigned i=0;i<6;i++) {
   __wrap_vPortEnterCritical();request_all();__wrap_vPortExitCritical();
   assert(mask==0 && enabled==0 && lr4_port_nesting==BOOT_NESTING);
  }
  assert(!uart_count && tick_count==6 && !switch_count);
  mask=0;pump(); /* stock vStartFirstTask's enable before SVC */
  assert(!switch_count && !uart_count && lr4_pendsv_deferred==1);
  started=true;rtos_mask_start();
  assert(enabled==((1U<<28)|(1U<<7)) && mask==0 && !lr4_port_nesting);
  assert(uart_count==1 && tick_count==6 && switch_count>=1 && !lr4_pendsv_deferred);
  /* Every combination of saved PRIMASK and independently enabled IRQs. */
  for(uint32_t prior: {0U,1U})for(uint32_t irqs: {0U,1U<<7,1U<<28,(1U<<28)|(1U<<7)}) {
   reset();mask=prior;enabled=irqs;
   uint32_t a=rtos_lock(),b=rtos_lock();
   assert(a==(irqs|(prior<<31)) && b==(1U<<31) && enabled==0 && mask==1);
   rtos_unlock(b);assert(enabled==0 && mask==1);
   rtos_unlock(a);assert(enabled==irqs && mask==prior);
  }
  /* A UART, tick and switch request during an incomplete update. */
  reset();uint32_t token=rtos_lock();mid_update=true;request_all();
  assert(!uart_count && !tick_count && !switch_count);
  mid_update=false;rtos_unlock(token);
  assert(uart_count==1 && tick_count==1 && switch_count>=1 && !pending_switch);
  /* Nested task critical sections preserve the single outer NVIC state. */
  reset();__wrap_vPortEnterCritical();__wrap_vPortEnterCritical();mid_update=true;request_all();
  __wrap_vPortExitCritical();assert(lr4_port_nesting==1 && enabled==0 && mask==1);
  assert(!uart_count && !tick_count && !switch_count);
  mid_update=false;__wrap_vPortExitCritical();
  assert(!lr4_port_nesting && uart_count==1 && tick_count==1 && switch_count>=1);
  /* Inject on each hardware operation in lock/release, including the
   * initial gap before NVIC disable and the final gap before MSR restore. */
  for(int point=1;point<=6;point++) {
   reset();injection=point;
   uint32_t a=rtos_lock();mid_update=true;pump();assert(!selection_active);
   mid_update=false;rtos_unlock(a);
   assert(!injection && mask==0 && enabled==((1U<<28)|(1U<<7)) && uart_count==1);
   assert(!pending_switch && !lr4_pendsv_deferred);
  }
  /* The scheduler's actual C body is gated in addition to stock CPSID. */
  reset();inject_selection_once=true;pending_switch=true;pump();
  assert(switch_count==1 && uart_count==1 && !selection_active && !mask);
  /* Broken nesting must still stop; startup cannot silently reset it. */
  verify_stops();
 }
 puts("HOST_IRQMASK PASS: bootstrap, opaque nested tokens, 6 injection windows, task/ISR masks, PendSV deferral, gated selection, nesting assertions; not MCU timing");
}
