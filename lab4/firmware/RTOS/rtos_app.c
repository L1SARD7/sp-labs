#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"
#include "rtos_app.h"
#include "recorder.h"
#include "metrics_stm32.h"
#include "board_stm32.h"
#include <string.h>

enum { FAST, SENSOR, COMMAND, STORAGE, TX, IDLE, N_TASKS };
enum { PI_NONE, PI_MUTEX, PI_BINARY, STARVE };
#if defined(LR4_STACK_FAULT)
#define SENSOR_WORDS 64
#elif defined(LR4_DIAG_ONLY)
#define SENSOR_WORDS 128
#else
#define SENSOR_WORDS 208
#endif
#ifdef LR4_DIAG_ONLY
enum { FAST_WORDS=160, COMMAND_WORDS=368, STORAGE_WORDS=112, TX_WORDS=80 };
#else
enum { FAST_WORDS=160, COMMAND_WORDS=304, STORAGE_WORDS=208, TX_WORDS=80 };
#endif
static Recorder *recorder;
static StaticTask_t tcbs[N_TASKS];
static StackType_t fast_stack[FAST_WORDS], command_stack[COMMAND_WORDS],
    storage_stack[STORAGE_WORDS], tx_stack[TX_WORDS], idle_stack[configMINIMAL_STACK_SIZE];
#if defined(LR4_STACK_FAULT)
/* Private guard below the deliberately undersized task, to contain this test. */
static StackType_t sensor_backing[384+SENSOR_WORDS];
#define sensor_stack (sensor_backing+384)
#else
static StackType_t sensor_stack[SENSOR_WORDS];
#endif
static const uint16_t stack_words[N_TASKS]={FAST_WORDS,SENSOR_WORDS,COMMAND_WORDS,
    STORAGE_WORDS,TX_WORDS,configMINIMAL_STACK_SIZE};
static const char *const names[N_TASKS]={"event","sensor","cmd","storage","uart_tx","IDLE"};
static TaskHandle_t handles[N_TASKS];
static volatile bool started, tx_busy, storage_busy, dispatch_pending;
extern Text *recorder_boot_text(void);
typedef struct { char bytes[192]; } TxFrame;
/* Queue only stable slot indices. Payload copies stay outside interrupt masks;
 * three normal slots cover two queued frames plus one physically in flight,
 * and two urgent slots cover its queue and in-flight frame. */
static TxFrame tx_frames[5];
static volatile uint32_t tx_slots;
static QueueHandle_t tx_queue, urgent_queue;
#ifdef LR4_DIAGNOSTICS
static QueueHandle_t test_queue;
#endif
static StaticQueue_t tx_cb, urgent_cb;
#ifdef LR4_DIAGNOSTICS
static StaticQueue_t test_cb;
static uint8_t test_bytes[4*sizeof(uint32_t)];
#endif
static uint8_t tx_bytes[2], urgent_bytes[1];
#ifdef LR4_DIAGNOSTICS
static SemaphoreHandle_t pi_mutex, pi_binary;
static StaticSemaphore_t pi_mutex_cb, pi_binary_cb;
#endif
static PerfStat tick_cost, dispatch_cost;
static volatile uint32_t tx_drops, tx_pending, irq_depth;
static uint64_t idle_us, task_since, idle_phase, irq_since, irq_total,
    dispatch_sent;
static int current=-1;
static uint64_t scheduler_begin_us, first_task_us;
#ifdef LR4_DIAGNOSTICS
static volatile unsigned experiment;
static volatile bool high_done, low_ready;
static uint64_t high_wait, starve_begin, starve_end, starve_idle_delta;
static UBaseType_t inherited_priority;
#endif
volatile uint32_t lr4_ready_observed __attribute__((section(".bss.lr4_ready_observed")));
static uint32_t phase_tx_drops;
extern void board_emergency_write(const char *text);
extern void board_uart_send_frame(const char *text);
__attribute__((noreturn)) static void fatal(const char *reason,const char *name);

#ifdef LR4_HOST
uint32_t rtos_lock(void) { uint32_t m=__get_PRIMASK(); __disable_irq(); return m; }
void rtos_unlock(uint32_t m) { __set_PRIMASK(m); }
#endif
bool rtos_running(void) { return started; }
static uint64_t now(void) { return metrics_now_us(NULL); }
static TickType_t ticks(uint32_t ms) {
    TickType_t t=(TickType_t)(((uint64_t)ms*configTICK_RATE_HZ+999)/1000);
    return t ? t : 1;
}
void rtos_sleep_ms(uint32_t ms) { if (started) vTaskDelay(ticks(ms)); }
Text *rtos_text(void) {
    return started ? (Text *)pvTaskGetThreadLocalStoragePointer(NULL,0) : recorder_boot_text();
}
static void line_send(Text *text) {
    text_append(text,"\r\n");
    recorder->io->base->serial_write(recorder->io->base->context,text->bytes);
}
void rtos_diagnostic_text(const char *text) {
    Text *t=rtos_text();text_start(t,text);line_send(t);
}
bool rtos_uart_write(const char *text) {
    if (!started || xTaskGetCurrentTaskHandle()==handles[TX]) return false;
    bool urgent=uxTaskPriorityGet(NULL)>=3;
    uint8_t slot=5;
    for(;;) {
        uint32_t mask=rtos_lock();
        for(unsigned i=urgent?3:0;i<(urgent?5U:3U);++i) {
            if(!(tx_slots&(1U<<i))) { tx_slots|=1U<<i;slot=(uint8_t)i;++tx_pending;break; }
        }
        if(slot==5 && urgent) ++tx_drops;
        rtos_unlock(mask);
        if(slot<5 || urgent) break;
        vTaskDelay(1);
    }
    if(slot==5) return true;
    TxFrame *const frame=&tx_frames[slot];
    size_t n=strlen(text);
    if(n>=sizeof(frame->bytes)) n=sizeof(frame->bytes)-1;
    memcpy(frame->bytes,text,n);frame->bytes[n]=0;
    TickType_t wait=urgent ? 0 : portMAX_DELAY;
    if(xQueueSend(urgent ? urgent_queue : tx_queue,&slot,wait)!=pdPASS) {
        uint32_t mask=rtos_lock();++tx_drops;--tx_pending;
        tx_slots&=~(1U<<slot);rtos_unlock(mask);
    } else xTaskNotifyGive(handles[TX]);
    return true;
}
void rtos_uart_drain(void) {
    if(!started) return;
    while(tx_pending) vTaskDelay(1);
}
static void initialize_task(Text *text) {
    vTaskSetThreadLocalStoragePointer(NULL,0,text);
    handles[IDLE]=xTaskGetIdleTaskHandle();
    if(!first_task_us) {
        first_task_us=now();
#ifndef LR4_HOST
        started=true;
        rtos_mask_start();
#endif
    }
}
static uint64_t runtime(void) {
    uint64_t value=idle_us;
    if(current==IDLE && irq_depth==0) value+=now()-task_since;
    return value;
}
void rtos_trace_out(void *task) {
    if(!started) return;
#ifndef LR4_HOST
    /* V11.1.0 ARM_CM0/non-MPU saves EXC_RETURN as the first stack word.
     * Every normal task must return to Thread mode using PSP. */
    const uint32_t *saved;
    memcpy(&saved,task,sizeof(saved));
    if(saved[0]!=UINT32_C(0xFFFFFFFD)) fatal("ctx",NULL);
#else
    (void)task;
#endif
    const uint64_t t=now();
    if(current==IDLE && irq_depth==0) idle_us+=t-task_since;
    current=-1;
}
void rtos_trace_in(void *task) {
    if(!started) return;
#ifndef LR4_HOST
    /* ARM_CM0 invokes both startup and PendSV hooks with PRIMASK set. */
    configASSERT(__get_PRIMASK()!=0);
#endif
    const uint64_t t=now();
    current=-1;
    for(unsigned i=0;i<N_TASKS;i++) if(handles[i]==task) current=(int)i;
    task_since=t;
    GPIOA->BSRR=(current==SENSOR ? GPIO_PIN_11 : (uint32_t)GPIO_PIN_11<<16) |
                (current==STORAGE ? GPIO_PIN_12 : (uint32_t)GPIO_PIN_12<<16);
    GPIOB->BSRR=(GPIOB->ODR&GPIO_PIN_1) ? (uint32_t)GPIO_PIN_1<<16 : GPIO_PIN_1;
}
void rtos_irq_enter(void) {
    if(!started) return;
    const uint32_t mask=rtos_lock();
    const uint64_t t=now();
    if(irq_depth++==0) {
        if(current==IDLE) idle_us+=t-task_since;
        irq_since=t;
    }
    rtos_unlock(mask);
}
void rtos_irq_exit(void) {
    if(!started) return;
    const uint32_t mask=rtos_lock();
    if(--irq_depth==0) { uint64_t t=now(); irq_total+=t-irq_since; task_since=t; }
    rtos_unlock(mask);
}
void rtos_rx_wake_from_isr(void) {
    if(started) { BaseType_t woken=pdFALSE; vTaskNotifyGiveFromISR(handles[COMMAND],&woken); portYIELD_FROM_ISR(woken); }
}
void rtos_event_wake_from_isr(void) {
    if(started) { BaseType_t woken=pdFALSE; vTaskNotifyGiveFromISR(handles[FAST],&woken); portYIELD_FROM_ISR(woken); }
}
void rtos_uart_wait_completion(void) {
    if(ulTaskNotifyTakeIndexed(1,pdTRUE,ticks(200))==0) fatal("tx_tc",NULL);
}
void rtos_uart_complete_from_isr(void) {
    BaseType_t woken=pdFALSE;
    vTaskNotifyGiveIndexedFromISR(handles[TX],1,&woken);
    portYIELD_FROM_ISR(woken);
}
void rtos_phase_begin(void) {
    const uint32_t mask=rtos_lock(); idle_phase=runtime(); phase_tx_drops=tx_drops;
    rtos_unlock(mask);
    rtos_storage_wake();
}
void rtos_storage_wake(void) { if(started && handles[STORAGE]) xTaskNotifyGive(handles[STORAGE]); }
void rtos_wait_storage_idle(void) {
    if(!started) return;
    rtos_storage_wake();
    while(storage_busy || recorder->save_requested || recorder->verify_requested) vTaskDelay(1);
}
uint64_t rtos_busy_us(uint64_t window) {
    uint64_t idle=runtime()-idle_phase;
    return window>(idle>window ? window : idle) ? window-idle : 0;
}
void rtos_memory(Text *text) {
    text_append(text," heap_used=0 stack_reserved=768");
    text_key(text," rx_bytes=",metrics_rx_bytes());
}
void rtos_tick(void) {
    if(!started) return;
    extern void FreeRTOS_SysTick_Handler(void);
    static unsigned divider;
    if(++divider < 1000/configTICK_RATE_HZ) return;
    divider=0;
    GPIOA->BSRR=GPIO_PIN_15;
    const uint64_t t=now();
    FreeRTOS_SysTick_Handler();
    perf_add(&tick_cost,(uint32_t)(now()-t));
    GPIOA->BSRR=(uint32_t)GPIO_PIN_15<<16;
}
/* HAL and SysTick64 stay at 1 kHz for both RTOS tick variants. */
void vPortSetupTimerInterrupt(void) {
    /* xPortStartScheduler already sets SysTick and PendSV together. Keep
     * those exact port priority settings; configure only the shared timer. */
    SysTick->LOAD=SystemCoreClock/1000-1;
    SysTick->CTRL=SysTick_CTRL_CLKSOURCE_Msk|SysTick_CTRL_TICKINT_Msk|SysTick_CTRL_ENABLE_Msk;
}
void vApplicationGetIdleTaskMemory(StaticTask_t **tcb,StackType_t **stack,configSTACK_DEPTH_TYPE *words) {
    *tcb=&tcbs[IDLE]; *stack=idle_stack; *words=configMINIMAL_STACK_SIZE;
    handles[IDLE]=(TaskHandle_t)&tcbs[IDLE];
}
/* Keep the core active while diagnosing the observed Wokwi idle/wakeup stall.
 * Blocking application tasks still sleep through the scheduler. This idle
 * policy makes no claim about low-power operation on a physical board. */
void vApplicationIdleHook(void) { __NOP(); }

__attribute__((noreturn)) static void fatal(const char *reason,const char *name) {
    (void)rtos_lock();
    board_emergency_write("\r\nFATAL "); board_emergency_write(reason);
    if(name) { board_emergency_write(" task="); board_emergency_write(name); }
    board_emergency_write("\r\nEND_FATAL\r\n");
#ifndef LR4_HOST
    SysTick->CTRL=0;
#endif
    for(;;) __NOP();
}
void rtos_assert(void) {
    /* Preserve the real call site under LTO. The exact ELF resolves this
     * return address; reuse the existing buffer and decimal formatter. */
    rtos_ready_failure((uint32_t)(uintptr_t)__builtin_return_address(0));
}
void rtos_ready_failure(uint32_t state) {
    (void)rtos_lock();
    /* Execution stops here. Borrow the boot buffer instead of adding a large
     * fault-handler stack frame or accessing a task's possibly stale TLS. */
    Text *t=recorder_boot_text();
    text_start(t,"guard");
    text_key(t," prior=",lr4_ready_observed);
    text_key(t," now=",state);
    fatal(t->bytes,NULL);
}
void vApplicationStackOverflowHook(TaskHandle_t task,char *name) { (void)task; fatal("stack_overflow",name); }
void vApplicationMallocFailedHook(void) { fatal("heap_exhausted",NULL); }

static void fast_task(void *arg) {
    (void)arg; Text text; initialize_task(&text);
    for(;;) {
        (void)ulTaskNotifyTake(pdTRUE,ticks(2));
        if(dispatch_pending) {
            uint64_t t=now(); GPIOB->BSRR=(uint32_t)GPIO_PIN_6<<16;
            dispatch_pending=false;
            perf_add(&dispatch_cost,(uint32_t)(t-dispatch_sent));
        }
        recorder_poll_probe(recorder);
        recorder_poll_lid(recorder);
    }
}
#if defined(LR4_STACK_FAULT)
__attribute__((noinline)) static void consume_undersized_stack(void) {
    volatile uint32_t scratch[112];
    for(unsigned i=0;i<112;i++) scratch[i]=i+1;
    vTaskDelay(1);
    if(scratch[111]!=112) fatal("guard_test_corrupted",NULL);
}
#endif
#ifdef LR4_DIAGNOSTICS
static void sensor_experiment(void) {
    if(experiment==STARVE) {
        uint32_t mask=rtos_lock(); uint64_t idle=runtime(); rtos_unlock(mask);
        starve_begin=now();
        while(now()-starve_begin<100000) __NOP();
        starve_end=now();
        mask=rtos_lock(); starve_idle_delta=runtime()-idle; rtos_unlock(mask);
        high_done=true;
    } else if(experiment==PI_MUTEX || experiment==PI_BINARY) {
        SemaphoreHandle_t lock=experiment==PI_MUTEX ? pi_mutex : pi_binary;
        /* The low-priority task must own the lock before the high task
         * measures contention. A periodic sensor wake can precede its notify. */
        while(!low_ready) vTaskDelay(1);
        uint64_t t=now();
        configASSERT(xSemaphoreTake(lock,ticks(200))==pdTRUE);
        high_wait=now()-t;
        configASSERT(xSemaphoreGive(lock)==pdTRUE);
        high_done=true;
    }
    while(experiment!=PI_NONE) vTaskDelay(1);
}
#endif
static void sensor_task(void *arg) {
    (void)arg; Text text; initialize_task(&text);
#if defined(LR4_STACK_FAULT)
    consume_undersized_stack();
    unsigned changed=0;
    for(unsigned i=0;i<384;i++) if(sensor_backing[i]!=0xDEADBEEFU) ++changed;
    text_start(&text,"OVERFLOW_UNCHECKED");
    text_key(&text," guard_changed_words=",changed);
    text_append(&text," hook_disabled=1\r\n");
    board_emergency_write(text.bytes);
    vTaskSuspend(NULL);
#endif
    TickType_t last=xTaskGetTickCount();
    for(;;) {
#ifdef LR4_DIAGNOSTICS
        if(experiment!=PI_NONE) { sensor_experiment(); last=xTaskGetTickCount(); }
#endif
#ifndef LR4_DIAG_ONLY
        recorder_poll_imu(recorder);
        recorder_poll_ntc(recorder);
#endif
        TickType_t period=ticks(recorder->imu_period_us/1000);
        TickType_t current_tick=xTaskGetTickCount();
        if((TickType_t)(current_tick-last)>=period) last=current_tick-period+1;
        (void)xTaskDelayUntil(&last,period);
    }
}
#ifdef LR4_DIAGNOSTICS
static void priority_low(void) {
    SemaphoreHandle_t lock=experiment==PI_MUTEX ? pi_mutex : pi_binary;
    configASSERT(xSemaphoreTake(lock,0)==pdTRUE);
    low_ready=true;
    (void)xTaskAbortDelay(handles[SENSOR]);
    xTaskNotifyGiveIndexed(handles[COMMAND],1);
    inherited_priority=uxTaskPriorityGet(NULL);
    uint64_t t=now(); while(now()-t<8000) __NOP();
    configASSERT(xSemaphoreGive(lock)==pdTRUE);
}
#endif
static void storage_task(void *arg) {
    (void)arg; Text text; initialize_task(&text);
    for(;;) {
        TickType_t wait=portMAX_DELAY;
#ifdef LR4_DIAGNOSTICS
        if(experiment==PI_MUTEX || experiment==PI_BINARY) {
            priority_low();
            while(experiment!=PI_NONE) vTaskDelay(1);
        }
#endif
#ifndef LR4_DIAG_ONLY
        uint64_t wake_at=UINT64_MAX;
        uint64_t t=now();
        uint32_t mask=rtos_lock();
        /* Claim the cycle before releasing the mask. Scenario changes wait
         * for storage_busy, so deadline arithmetic can safely be preempted. */
        storage_busy=true;
        const uint64_t old_end=recorder->phase_end;
        const unsigned old_scenario=recorder->scenario;
        const bool scheduled=t<old_end && old_scenario>=2 && (old_scenario==2 || recorder->saves<35);
        bool save=recorder->save_requested;
        recorder->save_requested=false;
        bool verify=recorder->verify_requested; recorder->verify_requested=false;
        rtos_unlock(mask);
        uint32_t skipped;
        if(scheduled) {
            save |= period_due(t,&recorder->next_save,old_scenario==3 ? 1500000 : 10000000,&skipped);
            wake_at=recorder->next_save<old_end ? recorder->next_save : old_end;
        }
        if(save) ++recorder->saves;
        if(save) recorder_save(recorder);
        if(verify) recorder_verify(recorder);
        if(wake_at!=UINT64_MAX) {
            const uint64_t end=now();
            wait=ticks((uint32_t)(wake_at>end ? wake_at-end : 0)/1000+1);
        }
        storage_busy=false;
#endif
        (void)ulTaskNotifyTake(pdTRUE,wait);
    }
}
static void tx_task(void *arg) {
    (void)arg; initialize_task(recorder_boot_text()); uint8_t slot;
    for(;;) {
        if(xQueueReceive(urgent_queue,&slot,0)==pdTRUE || xQueueReceive(tx_queue,&slot,0)==pdTRUE) {
            tx_busy=true; uint64_t t=now();
            board_uart_send_frame(tx_frames[slot].bytes);
            if(!recorder->reporting) perf_add(&recorder->stats[TASK_UART],(uint32_t)(now()-t));
            uint32_t mask=rtos_lock();--tx_pending;
            tx_slots&=~(1U<<slot);rtos_unlock(mask);
            tx_busy=false;
        } else (void)ulTaskNotifyTake(pdTRUE,portMAX_DELAY);
    }
}
static void os_stat(const char *name,const PerfStat *s) {
    Text *t=rtos_text(); text_start(t,"OS_STAT name="); text_append(t,name);
    text_key(t," n=",s->count);text_key(t," min_us=",s->count?s->min:0);
    text_key(t," avg_us=",s->count?s->sum/s->count:0);text_key(t," max_us=",s->max); line_send(t);
}
static void task_report(void) {
    TaskStatus_t status[N_TASKS]; uint64_t total=0;
    UBaseType_t count=uxTaskGetSystemState(status,N_TASKS,&total);
    configASSERT(count==N_TASKS);
    uint64_t at=now();
    for(unsigned i=0;i<count;i++) {
        unsigned index=0; while(index<N_TASKS && handles[index]!=status[i].xHandle) ++index;
        if(index>=N_TASKS) fatal("task_id",NULL);
        Text *t=rtos_text(); text_start(t,"TASK name=");text_append(t,status[i].pcTaskName);
        text_key(t," priority=",status[i].uxCurrentPriority);
        text_key(t," state=",status[i].eCurrentState);
        text_key(t," runtime_us=",status[i].ulRunTimeCounter);
        text_key(t," permille=",total?status[i].ulRunTimeCounter*1000/total:0);
        text_key(t," stack_reserved_bytes=",stack_words[index]*sizeof(StackType_t));
        text_key(t," stack_free_min_bytes=",status[i].usStackHighWaterMark*sizeof(StackType_t));
        line_send(t);
    }
    Text *t=rtos_text();text_start(t,"HEAP");
#if configSUPPORT_DYNAMIC_ALLOCATION
    text_key(t," free=",xPortGetFreeHeapSize());text_key(t," min_ever_free=",xPortGetMinimumEverFreeHeapSize());
#else
    text_append(t," free=0 min_ever_free=0");
#endif
    text_key(t," total=",configTOTAL_HEAP_SIZE);line_send(t);
    text_start(t,"OS_COUNTS");text_key(t," at_us=",at);
    text_key(t," native_total_us=",total);
    text_key(t," kernel_tick_hz=",configTICK_RATE_HZ);
    text_key(t," irq_us=",irq_total);
    text_key(t," tx_dropped=",tx_drops-phase_tx_drops);line_send(t);
    uint32_t mask=rtos_lock(); PerfStat tick=tick_cost,dispatch=dispatch_cost;rtos_unlock(mask);
    os_stat("tick_body",&tick);os_stat("notify_dispatch",&dispatch);
    text_start(t,"OS_STARTUP");text_key(t," scheduler_begin_us=",scheduler_begin_us);
    text_key(t," first_task_us=",first_task_us);
    text_key(t," bootstrap_us=",first_task_us-scheduler_begin_us);line_send(t);
    rtos_diagnostic_text("END_TASKS");
}
#ifdef LR4_DIAGNOSTICS
static void quiesce(void) {
    recorder->automatic=false;recorder->phase_end=UINT64_MAX;
    recorder->scenario=1;recorder->io->probe(recorder->io->base->context,PROBE_STRESS,false);
    while(storage_busy) vTaskDelay(1);
    rtos_uart_drain();
}
#endif
bool rtos_command(const char *command) {
#ifdef LR4_DIAGNOSTICS
    if(!strcmp(command,"os all")) {
        static const char *const script[]={"os bench","os pi mutex","os pi binary","os queue","os queue block","os starve","tasks"};
        for(unsigned i=0;i<sizeof(script)/sizeof(script[0]);i++) (void)rtos_command(script[i]);
        rtos_diagnostic_text("DONE os_tests_finished=1");
    } else
#endif
    if(!strcmp(command,"tasks") || !strcmp(command,"TASKS")) task_report();
    else if(!strcmp(command,"os bench")) {
        dispatch_cost=(PerfStat){0};
        for(unsigned i=0;i<50;i++) {
            dispatch_sent=now();dispatch_pending=true;GPIOB->BSRR=GPIO_PIN_6;
            xTaskNotifyGive(handles[FAST]);vTaskDelay(ticks(2));
        }
        os_stat("notify_dispatch",&dispatch_cost);
    }
#ifdef LR4_DIAGNOSTICS
    else if(!strcmp(command,"os pi mutex") || !strcmp(command,"os pi binary")) {
        quiesce(); high_done=false;low_ready=false;high_wait=0;
        (void)ulTaskNotifyTakeIndexed(1,pdTRUE,0);
        experiment=!strcmp(command,"os pi mutex") ? PI_MUTEX : PI_BINARY;
        xTaskNotifyGive(handles[STORAGE]);
        (void)ulTaskNotifyTakeIndexed(1,pdTRUE,portMAX_DELAY);
        uint64_t t=now();while(now()-t<40000) __NOP();
        while(!high_done) vTaskDelay(1);
        Text *text=rtos_text();text_start(text,"PI kind=");
        text_append(text,experiment==PI_MUTEX?"mutex":"binary");
        text_key(text," wait_us=",high_wait);text_key(text," low_effective_priority=",inherited_priority);
        text_append(text," low_base_priority=1 high_priority=3 medium_priority=2");
        experiment=PI_NONE;line_send(text);
    } else if(!strcmp(command,"os starve")) {
        quiesce();high_done=false;experiment=STARVE;
        (void)xTaskAbortDelay(handles[SENSOR]);
        while(!high_done) vTaskDelay(1);
        experiment=PI_NONE;Text *t=rtos_text();text_start(t,"STARVATION");
        text_key(t," duration_us=",starve_end-starve_begin);text_key(t," idle_cpu_us=",starve_idle_delta);
        text_append(t," starving_priority=3 event_priority=4");line_send(t);
    } else if(!strcmp(command,"os queue") || !strcmp(command,"os queue block")) {
        (void)xQueueReset(test_queue);unsigned accepted=0,lost=0;
        uint64_t begin=now();
        for(uint32_t i=0;i<32;i++) {
            TickType_t timeout=!strcmp(command,"os queue block")?ticks(5):0;
            if(xQueueSend(test_queue,&i,timeout)==pdPASS) ++accepted;else ++lost;
        }
        unsigned drained=0;uint32_t value;
        while(xQueueReceive(test_queue,&value,0)==pdPASS) ++drained;
        Text *t=rtos_text();text_start(t,"QUEUE_TEST capacity=4 attempts=32");
        text_key(t," accepted=",accepted);text_key(t," lost_or_timeout=",lost);
        text_key(t," drained=",drained);text_key(t," duration_us=",now()-begin);line_send(t);
    }
#endif
    else return false;
    return true;
}
static void command_task(void *arg) {
    (void)arg;Text text; initialize_task(&text);
    recorder_console_ready(recorder);
    for(;;) {
#ifndef LR4_DIAG_ONLY
        recorder_monitor(recorder);
        recorder_poll_commands(recorder);
#else
        static char command[48]; static unsigned used;
        RxByte byte;
        for(unsigned i=0;i<64 && recorder->io->receive(NULL,&byte);i++) {
            if(byte.byte=='\r' || byte.byte=='\n') {
                if(used) {
                    command[used]=0;
                    if(!rtos_command(command)) rtos_diagnostic_text("HELP tasks | os all | os bench | os pi mutex | os pi binary | os starve | os queue | os queue block");
                }
                used=0;
            } else if(byte.byte>=32 && byte.byte<=126 && used+1<sizeof(command)) command[used++]=(char)byte.byte;
        }
#endif
        (void)ulTaskNotifyTake(pdTRUE,ticks(5));
    }
}
void rtos_start(struct Recorder *app) {
    recorder=app;
    scheduler_begin_us=now();
    GPIO_InitTypeDef gpio={.Pin=GPIO_PIN_11|GPIO_PIN_12|GPIO_PIN_15,.Mode=GPIO_MODE_OUTPUT_PP,.Speed=GPIO_SPEED_FREQ_LOW};
    HAL_GPIO_Init(GPIOA,&gpio); gpio.Pin=GPIO_PIN_6;HAL_GPIO_Init(GPIOB,&gpio);
    tx_queue=xQueueCreateStatic(2,sizeof(uint8_t),tx_bytes,&tx_cb);
    urgent_queue=xQueueCreateStatic(1,sizeof(uint8_t),urgent_bytes,&urgent_cb);

#ifdef LR4_DIAGNOSTICS
    test_queue=xQueueCreateStatic(4,sizeof(uint32_t),test_bytes,&test_cb);
    pi_mutex=xSemaphoreCreateMutexStatic(&pi_mutex_cb);
    pi_binary=xSemaphoreCreateBinaryStatic(&pi_binary_cb);
    configASSERT(tx_queue&&urgent_queue&&test_queue&&pi_mutex&&pi_binary);
    configASSERT(xSemaphoreGive(pi_binary)==pdTRUE);
#else
    configASSERT(tx_queue&&urgent_queue);
#endif
#if defined(LR4_HEAP_FAULT)
    configASSERT(xQueueCreate(64,sizeof(uint32_t))!=NULL);
#endif
#ifndef LR4_STACK_FAULT
    handles[FAST]=xTaskCreateStatic(fast_task,names[FAST],FAST_WORDS,NULL,4,fast_stack,&tcbs[FAST]);
#endif
#ifdef LR4_STACK_FAULT
    for(unsigned i=0;i<384;i++) sensor_backing[i]=0xDEADBEEFU;
#endif
    handles[SENSOR]=xTaskCreateStatic(sensor_task,names[SENSOR],SENSOR_WORDS,NULL,3,sensor_stack,&tcbs[SENSOR]);
#ifndef LR4_STACK_FAULT
    handles[COMMAND]=xTaskCreateStatic(command_task,names[COMMAND],COMMAND_WORDS,NULL,2,command_stack,&tcbs[COMMAND]);
    handles[STORAGE]=xTaskCreateStatic(storage_task,names[STORAGE],STORAGE_WORDS,NULL,1,storage_stack,&tcbs[STORAGE]);
    handles[TX]=xTaskCreateStatic(tx_task,names[TX],TX_WORDS,NULL,1,tx_stack,&tcbs[TX]);
    for(unsigned i=0;i<IDLE;i++) configASSERT(handles[i]);
#else
    configASSERT(handles[SENSOR]);
#endif
#ifdef LR4_HOST
    started=true;
#endif
    vTaskStartScheduler();fatal("scheduler_returned",NULL);
}

__attribute__((used,externally_visible)) int __aeabi_idiv0(int value) { (void)value; fatal("division_by_zero",NULL); }
__attribute__((used,externally_visible)) long long __aeabi_ldiv0(long long value) { (void)value; fatal("division_by_zero",NULL); }
