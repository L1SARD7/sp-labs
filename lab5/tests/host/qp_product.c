/* Real QP/FreeRTOS POSIX. Peripheral models exercise logic, not MCU timing. */
#define _POSIX_C_SOURCE 200809L
#include "app.h"
#include "bsp.h"
#ifdef LR5_DIAGNOSTICS
#include "experiments.h"
#endif
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <stdatomic.h>
static uint64_t tx_due;static char const *tx_owner;static char tx_expected[192];
static QActive *host_registry[6];
static atomic_uint boot_accels;static uint64_t last_accel_us;
static bool boot_released;static unsigned boot_releases,task_entries;
static uint64_t epoch,busy_until;static uint8_t flash[3*4096];static bool wel,flash_on,impact_once;
static unsigned impacts,lids,faults,recoveries,saves,verify3,verify4,late,lines;
static unsigned log_ends,tail_shift_ms;static uint64_t log_ended_at;static bool tail_ready;
static unsigned active_cancels,deferred_cancels;
static unsigned crc_parts,crc_part_max,slow_crc_samples;
void __real_app_post(QActive *,enum_t,uint64_t,uint32_t,uint32_t);
void __wrap_app_post(QActive *to,enum_t sig,uint64_t at,uint32_t a,uint32_t b){
 if(to==AO_Logger&&sig==CANCEL_SIG){if(flash_on)++active_cancels;else ++deferred_cancels;}
 __real_app_post(to,sig,at,a,b);
}
#ifdef LR5_STATUS_BURST_TEST
#ifdef LR5_SLOW_STATUS_TEST
enum { BURST_REQUESTS=120, BURST_REPORT_COMMANDS=125 };
#else
enum { BURST_REQUESTS=80, BURST_REPORT_COMMANDS=85 };
#endif
static unsigned burst_sent,burst_acks,burst_responses,burst_verified;static bool burst_reported;
#endif
static bool lid_led_open;static uint64_t lid_led_changed;
static uint64_t probe_due,diag_done;static bool alarm_seen;
#ifdef LR5_SLOW_IMU_TEST
static uint64_t cadence_previous;static uint32_t cadence_count,cadence_max_gap;
static void cadence_sample(void){
 uint64_t at=bsp_now();if(at<1000000U||at>5800000U)return;
 if(cadence_previous){uint32_t gap=(uint32_t)(at-cadence_previous);if(gap>cadence_max_gap)cadence_max_gap=gap;}
 cadence_previous=at;++cadence_count;
}
IoStatus __real_ntc_convert(uint16_t,int16_t *);
IoStatus __wrap_ntc_convert(uint16_t raw,int16_t *out){
 uint64_t until=bsp_now()+7000U;while(bsp_now()<until){}
 return __real_ntc_convert(raw,out);
}
#endif
#ifdef LR5_SLOW_STATUS_TEST
void __real_text_start(Text *,char const *);
void __wrap_text_start(Text *text,char const *line){
 static bool once;
 if(!once&&!strcmp(line,"CMD received=\"status\"\r\n> STATUS")){
  once=true;unsigned before=boot_accels;uint64_t end=bsp_now()+30000U;
  while(bsp_now()<end){}
  unsigned starts=boot_accels-before;
  fprintf(stderr,"HOST_STATUS_PREEMPT native_priority=%u delay_us=30000 sensor_starts=%u\n",(unsigned)uxTaskPriorityGet(NULL),starts);
  assert(starts>=1);
 }
 __real_text_start(text,line);
}
#endif
volatile uint32_t lr4_ready_observed;
uint32_t __real_crc32_update(uint32_t,const uint8_t *,size_t);
uint32_t __wrap_crc32_update(uint32_t crc,const uint8_t *p,size_t n){
 /* Only Logger's external streaming call is wrapped; journal.c's own full
  * record/readback CRC calls remain internal to that translation unit. */
 assert(uxTaskPriorityGet(NULL)==1&&n<=32U);
 ++crc_parts;if(n>crc_part_max)crc_part_max=n;
#ifdef LR5_SLOW_SAVE_TEST
 static bool once;if(!once){
  once=true;unsigned before=boot_accels;uint64_t end=bsp_now()+100000U;
  while(bsp_now()<end){}
  slow_crc_samples=boot_accels-before;assert(slow_crc_samples>=2);
 }
#endif
 return __real_crc32_update(crc,p,n);
}
void rtos_trace_queue_failure(void const *q,uint32_t used,uint32_t capacity){
 unsigned p=0;for(unsigned i=1;i<=5;i++)if(host_registry[i]&&host_registry[i]->eQueue==q)p=i;
 fprintf(stderr,"HOST_QUEUE_FULL ao=%u used=%u cap=%u\n",p,used,capacity);
}
static uint64_t monotonic(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return (uint64_t)t.tv_sec*1000000U+t.tv_nsec/1000U;}
uint64_t bsp_now(void){return monotonic()-epoch;}uint32_t bsp_ms(void){return (uint32_t)(bsp_now()/1000U);}uint64_t metrics_now_us(void *p){(void)p;return bsp_now();}uint32_t bsp_tick_hz(void){return configTICK_RATE_HZ;}char const *bsp_build(void){return "HOST_LOGIC";}
void bsp_task_enter(void *active){
 assert(active!=NULL);assert(xTaskGetSchedulerState()==taskSCHEDULER_RUNNING);++task_entries;
 if(!boot_released){boot_released=true;++boot_releases;}
}
BaseType_t __real_xQueueReceive(QueueHandle_t,void *,TickType_t);
BaseType_t __wrap_xQueueReceive(QueueHandle_t queue,void *item,TickType_t wait){
 if(!boot_released)bsp_fatal("boot_not_released",1);
 return __real_xQueueReceive(queue,item,wait);
}
void bsp_init(void){epoch=monotonic();memset(flash,255,sizeof(flash));puts("BOOT lab=5 build=HOST_LOGIC release=rebuilt domain=HOST_LOGIC framework=QP/C-8.1.6 kernel=FreeRTOS-V11.1.0");}void bsp_register(void *p,unsigned w,unsigned n){QActive *ao=p;host_registry[ao->prio]=ao;(void)w;(void)n;}
bool bsp_lid(void){static bool open;static unsigned cycle;static uint64_t changed;uint64_t at=bsp_now();if(at<1800000U)return false;if(!cycle){cycle=1;open=true;changed=at;}if(open&&lids>=cycle){open=false;changed=at;}else if(!open&&cycle<40&&!lid_led_open&&at-changed>=50000U&&at-lid_led_changed>=10000U){++cycle;open=true;changed=at;}return open;}
void bsp_lid_led(bool b){lid_led_open=b;lid_led_changed=bsp_now();}void bsp_probe(unsigned p,bool b){if(p==2){flash_on=b;
#ifdef LR5_DIAGNOSTICS
if(b)probe_due=bsp_now()+5000;
#endif
}}void bsp_adc_start(void){}bool bsp_adc_read(uint16_t *p){*p=2048;return true;}
void bsp_i2c_begin(BspI2c *t,uint8_t op){if(op==BUS_ACCEL){++boot_accels;last_accel_us=bsp_now();}*t=(BspI2c){.status=IO_OK};t->op[0]=op;}
int bsp_i2c_step(BspI2c *t){
#ifdef LR5_SLOW_IMU_TEST
uint64_t slow_end=bsp_now()+8000U;while(bsp_now()<slow_end){}
#endif
#ifdef LR5_BOOT_TEST
uint64_t until=bsp_now()+6000U;while(bsp_now()<until){}
#endif
if(t->status!=IO_OK)return BSP_DONE;if(++t->index<3)return BSP_MORE;if(t->op[0]==BUS_INIT){t->used=1;t->data[0]=0x68;}else{int16_t z=8192;if(flash_on&&!impact_once){z=18022;impact_once=true;}t->used=6;t->data[4]=(uint16_t)z>>8;t->data[5]=(uint16_t)z;
#ifdef LR5_SLOW_IMU_TEST
cadence_sample();
#endif
}return BSP_DONE;}
void bsp_i2c_release(void){}void bsp_spi_cancel(void){}
void bsp_spi_begin(BspSpi *t,uint8_t op,uint32_t a,uint8_t const *out,uint8_t *in,uint16_t n){*t=(BspSpi){.prefix={op,a>>16,a>>8,a},.length=n,.out=out,.in=in,.status=IO_OK};}
int bsp_spi_step(BspSpi *t){
#ifdef LR5_BOOT_TEST
if(t->prefix[0]==0x9f&&bsp_now()<250000U)return BSP_WAIT;
#endif
uint8_t op=t->prefix[0];uint64_t at=bsp_now();if(op==3&&!t->pending){t->pending=true;return BSP_WAIT;}uint32_t a=((uint32_t)t->prefix[1]<<16)|((uint32_t)t->prefix[2]<<8)|t->prefix[3];if(op==0x9f){t->in[0]=0xef;t->in[1]=0x40;t->in[2]=0x17;}else if(op==6)wel=true;else if(op==5)t->in[0]=(at<busy_until?1:0)|(wel?2:0);else{assert(a>=SNAP_BASE-SNAP_BANK&&a-(SNAP_BASE-SNAP_BANK)+t->length<=sizeof(flash));unsigned o=a-(SNAP_BASE-SNAP_BANK);if(op==3)memcpy(t->in,flash+o,t->length);else if(op==0x20){assert(wel&&at>=busy_until);wel=false;memset(flash+(o&~4095U),255,4096);busy_until=at+220000;}else if(op==2){assert(wel&&at>=busy_until&&t->length<=32&&((a&255U)+t->length)<=256);wel=false;for(unsigned i=0;i<t->length;++i)flash[o+i]&=t->out[i];busy_until=at+2000;}else assert(!"SPI opcode");}return BSP_DONE;}
void bsp_uart_start(char const *s){
#ifdef LR5_SLOW_IMU_TEST
if(strstr(s,"END_QSTAT")){printf("HOST_CADENCE samples=%u max_gap_us=%u\n",cadence_count,cadence_max_gap);assert(cadence_count>=90&&cadence_max_gap<150000U);}
#endif
assert(tx_due==0);assert(strlen(s)<sizeof(tx_expected));strcpy(tx_expected,s);tx_owner=s;tx_due=bsp_now()+strlen(s)*87U;
fputs(s,stdout);fflush(stdout);if(strstr(s,"END_QSTAT"))printf("HOST_CRC parts=%u max_part=%u slow_samples=%u\n",crc_parts,crc_part_max,slow_crc_samples);
if(strstr(s,"LOG_END")){++log_ends;log_ended_at=bsp_now();}
#ifdef LR5_STATUS_BURST_TEST
if(strncmp(s,"CMD received=\"status\"\r\n> STATUS",31)==0){++burst_acks;++burst_responses;}
if(strstr(s,"SAVED status=OK generation=1 records=0"))++burst_verified;
char count_pattern[48];snprintf(count_pattern,sizeof(count_pattern),"COUNTS commands=%u ",BURST_REPORT_COMMANDS);
if(strstr(s,count_pattern))burst_reported=true;
if(strstr(s,"END_QSTAT")){BspStatusBatch state;bsp_status_take(&state);assert(state.pending==0);assert(burst_sent==BURST_REQUESTS&&burst_acks==BURST_REQUESTS&&burst_responses==BURST_REQUESTS&&burst_verified==1&&burst_reported&&saves==1);printf("HOST_STATUS_BURST PASS accepted=%u receipts=%u responses=%u pending=%u verify=%u report_commands=%u\n",burst_sent,burst_acks,burst_responses,state.pending,burst_verified,BURST_REPORT_COMMANDS);exit(0);}
#endif
#ifdef LR5_BOOT_TEST
if(strstr(s,"CONSOLE_READY")){assert(boot_releases==1&&task_entries==5&&boot_accels==1&&bsp_now()<2000000U);puts("HOST_BOOTSTRAP PASS: paused polling until READY; slow I2C and delayed Flash; first AO releases boot before first queue wait; five original QP tasks entered.");exit(0);}
#endif

#ifdef LR5_DIAGNOSTICS
if(strstr(s,"DIAG_DONE"))diag_done=bsp_now();
if(strstr(s,"ALARM_LATENCY"))alarm_seen=true;
if(strstr(s,"END_QSTAT")){if(LR5_EXPERIMENT==XP_LOGGER_BLOCK)assert(alarm_seen);puts("HOST_QPC_EXPERIMENT PASS; functional completion only, NO MCU timings.");exit(0);}
#endif
if(strstr(s,"EVENT seq=")){impacts+=strstr(s,"type=IMPACT")!=NULL;lids+=strstr(s,"type=LID_OPEN")!=NULL;faults+=strstr(s,"type=MPU_FAULT")!=NULL;recoveries+=strstr(s,"type=MPU_RECOVERED")!=NULL;}saves+=strstr(s,"SAVE t_us=")&&strstr(s,"status=OK");verify3+=strstr(s,"SAVED status=OK generation=3 records=32")!=NULL;verify4+=strstr(s,"SAVED status=OK generation=4 records=32")!=NULL;late+=strstr(s,"LATE_IGNORED")!=NULL;if(strstr(s,"END_QSTAT")){fprintf(stderr,"COUNTS %u %u %u %u %u %u %u %u\n",impacts,lids,faults,recoveries,saves,verify3,verify4,late);assert(bsp_now()-last_accel_us<100000U);assert(impacts==1&&lids==40&&faults==1&&recoveries==1&&saves==4&&verify3==3&&verify4==1&&late==2);assert(QF_getPoolFree(4)==1);printf("HOST_CANCEL active=%u deferred=%u tail_shift_ms=%u\n",active_cancels,deferred_cancels,tail_shift_ms);assert(active_cancels==1&&deferred_cancels==1);puts("HOST_QPC_PRODUCT PASS; immutable save, 40 lid/ring32, deferred VERIFY/SAVE, fault/recovery, both cancellation paths. NO MCU timings.");exit(0);}}
void bsp_tasks_begin(void){}bool bsp_tasks_line(unsigned n,Text *t){if(n)return false;text_start(t,"END_TASKS\r\n");return true;}
bool bsp_qstat_line(unsigned n,Text *t){if(n<4){text_start(t,"POOL id=");text_u64(t,n+1);text_key(t," min_free=",QF_getPoolMin(n+1));text_append(t,"\r\n");return true;}if(n==4){text_start(t,"END_QSTAT\r\n");return true;}return false;}
void bsp_phase(void){}uint64_t bsp_busy(uint64_t n){return n;}uint32_t bsp_rx(void){return lines;}uint32_t bsp_rx_dropped(void){return 0;}void bsp_drop_rx(uint32_t n){(void)n;assert(!"RX loss");}uint32_t bsp_rx_ore(void){return 0;}uint32_t bsp_event_dropped(void){return 0;}uint32_t bsp_text_dropped(void){return 0;}uint32_t bsp_heap_attempts(void){return 0;}void bsp_drop_text(void){assert(!"text loss");}uint32_t bsp_stack(void){return 0;}
void rtos_trace_in(void *t){(void)t;}void rtos_trace_out(void *t){(void)t;}void rtos_trace_queue(void const *q,uint32_t n){(void)q;(void)n;}
_Noreturn void bsp_fatal(char const *s,int n){fprintf(stderr,"FATAL %s %d\n",s,n);exit(3);}_Noreturn void rtos_assert(void){bsp_fatal("FreeRTOS",1);}_Noreturn void rtos_ready_failure(uint32_t n){bsp_fatal("Ready",n);}Q_NORETURN Q_onError(char const *const s,int_t const n){bsp_fatal(s,n);}
void QF_onStartup(void){}void QF_onCleanup(void){}void vApplicationIdleHook(void){}void vApplicationStackOverflowHook(TaskHandle_t t,char *n){(void)t;bsp_fatal(n,2);}void vApplicationMallocFailedHook(void){bsp_fatal("heap",2);}
void vApplicationGetIdleTaskMemory(StaticTask_t **t,StackType_t **s,uint32_t *n){static StaticTask_t tcb;static StackType_t stack[configMINIMAL_STACK_SIZE];*t=&tcb;*s=stack;*n=Q_DIM(stack);}
void vApplicationTickHook(void){static struct{unsigned ms;char const *line;}const script[]={
#ifdef LR5_BOOT_TEST
{5000,"status"}
#elif defined(LR5_STATUS_BURST_TEST)
{100,"auto off"},{150,"period 20"},{200,"save"},{1800,"verify"},{2500,"stats"},{3500,"qstat"}
#elif defined(LR5_DIAGNOSTICS)
{100,"run"}
#else
{100,"auto off"},{150,"period 20"},{200,"status"},{300,"save"},{900,"verify"},{980,"verify"},{985,"save"},{990,"verify"},{995,"verify"},{1000,"verify"},{1600,"verify"},{5200,"log"},{5300,"save"},{5800,"verify"},{6000,"fault nack"},{6500,"status"},{7000,"stats"},{9200,"log"},{9550,"verify"},{9555,"qp late"},{9900,"qp late"},{10300,"verify"},{10700,"save"},{11500,"verify"},{12300,"qstat"}
#endif
};BaseType_t wake=pdFALSE;
/* Model the target's tick gate. No QP timer can release the bootstrap itself. */
if(!boot_released)return;
if(tx_due&&bsp_now()>=tx_due){assert(strcmp(tx_owner,tx_expected)==0);tx_due=0;static QEvt const done=QEVT_INITIALIZER(TX_DONE_SIG);QACTIVE_POST_FROM_ISR(AO_Console,&done,&wake,NULL);}
QTIMEEVT_TICK_FROM_ISR(0,&wake,NULL);
#ifdef LR5_STATUS_BURST_TEST
#ifdef LR5_SLOW_STATUS_TEST
if((burst_sent==0&&bsp_now()>=350000U)||(burst_sent==40&&bsp_now()>=400000U)||(burst_sent==80&&bsp_now()>=450000U)){
#else
if((burst_sent==0&&bsp_now()>=350000U)||(burst_sent==40&&bsp_now()>=1100000U)){
#endif
 for(unsigned i=0;i<40;++i){bsp_status_from_isr(bsp_now(),&wake);++burst_sent;}
}
#endif
#ifdef LR5_DIAGNOSTICS
bsp_xp_tick(&wake);
if(probe_due&&bsp_now()>=probe_due){probe_due=0;DataEvt *r=Q_NEW_FROM_ISR(DataEvt,PROBE_SIG);r->at=bsp_now();QACTIVE_POST_FROM_ISR(AO_Controller,&r->super,&wake,NULL);}
#endif
unsigned ms=bsp_now()/1000U;
if(lines<Q_DIM(script)){
 unsigned due=script[lines].ms;bool ready=true;
#if !defined(LR5_BOOT_TEST) && !defined(LR5_STATUS_BURST_TEST) && !defined(LR5_DIAGNOSTICS)
 /* Cancellation tests require the REPORT/LOG scratch to be released. A slow
  * I2C actor can delay Console's final LOG ACK; do not inject qp late into
  * that unrelated stream and then mistake its legitimate BUSY for a failure.
  * Shift the whole tail, preserving VERIFY -> qp late spacing and assertions. */
 if(due>=9550U){
  if(!tail_ready){
   if(log_ends<2||bsp_now()-log_ended_at<50000U)ready=false;
   else {tail_shift_ms=ms>9550U?ms-9550U:0;tail_ready=true;}
  }
  due+=tail_shift_ms;
 }
#endif
 if(ready&&ms>=due){LineEvt *e=Q_NEW_FROM_ISR(LineEvt,COMMAND_SIG);e->at=bsp_now();e->invalid=0;e->source=1;strcpy(e->line,script[lines++].line);QACTIVE_POST_FROM_ISR(AO_Console,&e->super,&wake,NULL);}
}
#ifdef LR5_DIAGNOSTICS
if(lines==Q_DIM(script)&&diag_done&&bsp_now()-diag_done>100000U){++lines;LineEvt *e=Q_NEW_FROM_ISR(LineEvt,COMMAND_SIG);e->at=bsp_now();e->invalid=0;e->source=1;strcpy(e->line,"qstat");QACTIVE_POST_FROM_ISR(AO_Console,&e->super,&wake,NULL);}
#endif
if(ms>14000U+tail_shift_ms)bsp_fatal("host_timeout",1);portYIELD_FROM_ISR(wake);}
int main(void){bsp_init();App_start();return QF_run();}
