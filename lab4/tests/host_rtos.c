/* Functional scheduler test only. POSIX times/stacks are NOT STM32 metrics. */
#define _DEFAULT_SOURCE
#include "FreeRTOS.h"
#include "task.h"
#include "recorder.h"
#include "rtos_app.h"
#include "board_stm32.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <assert.h>

GPIO_TypeDef host_a,host_b;
HostSysTick host_systick;
static uint64_t epoch,busy_until,long_at;
static bool wel,long_active,probe_sent,impact_seen,impact_during_flash,mutex_seen,binary_seen,queue_seen,starve_seen;
static bool done,lid_progress;
static uint64_t mutex_wait,binary_wait;
static uint8_t memory[3*4096];
static Recorder app;
static const char *input="auto off\nperiod 20\ns3\n";
static unsigned input_at;
#ifdef LR4_HOST_STALE_READY
extern volatile UBaseType_t uxTopReadyPriority;
static unsigned stale_cache_injections;
#endif
static uint32_t received_total;
uint32_t metrics_rx_bytes(void) { return received_total; }
uint64_t metrics_now_us(void *unused) {
    (void)unused;struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);
    uint64_t us=(uint64_t)t.tv_sec*1000000+t.tv_nsec/1000;
    if(!epoch) epoch=us;
    return us-epoch;
}
static uint32_t millis(void *unused) { return (uint32_t)(metrics_now_us(unused)/1000); }
static void delay_ms(void *unused,uint32_t ms) {
    (void)unused;if(rtos_running()) rtos_sleep_ms(ms);else usleep(ms*1000);
}
static IoStatus registers(void *unused,uint8_t address,uint8_t reg,uint8_t *bytes,size_t n) {
    (void)unused;(void)address;memset(bytes,0,n);
    if(reg==0x75) bytes[0]=0x68;
    if(reg==0x3b && n>=6) {
        uint64_t t=metrics_now_us(NULL);
        bool high=long_active && t-long_at>=80000 && t-long_at<140000;
        int16_t z=high?18022:8192;bytes[4]=(uint16_t)z>>8;bytes[5]=(uint16_t)z;
        if(high) impact_during_flash=true;
    }
    return IO_OK;
}
static IoStatus write_reg(void *p,uint8_t a,uint8_t r,uint8_t v) {
    (void)p;(void)a;(void)r;(void)v;return IO_OK;
}
static IoStatus i2c_start(void *p) { (void)p;return IO_OK; }
static IoStatus adc(void *p,uint16_t *raw) { (void)p;*raw=2048;return IO_OK; }
static bool lid(void *p) { (void)p;return false; }
static void led(void *p,bool on) { (void)p;(void)on; }
static uint32_t zero(void *p) { (void)p;return 0; }
static IoStatus spi(void *unused,const uint8_t *tx,uint8_t *rx,size_t n) {
    (void)unused;memset(rx,0,n);
    uint64_t t=metrics_now_us(NULL);
    if(tx[0]==0x9f) { assert(n==4);rx[1]=0xef;rx[2]=0x40;rx[3]=0x17; }
    else if(tx[0]==0x06) wel=true;
    else if(tx[0]==0x05) rx[1]=(t<busy_until?1:0)|(wel?2:0);
    else {
        assert(n>=4);
        uint32_t address=((uint32_t)tx[1]<<16)|((uint32_t)tx[2]<<8)|tx[3];
        assert(address>=SNAPSHOT_BASE && address-SNAPSHOT_BASE<sizeof(memory));
        uint32_t offset=address-SNAPSHOT_BASE;
        if(tx[0]==0x03) { assert(offset+n-4<=sizeof(memory));memcpy(rx+4,memory+offset,n-4); }
        else if(tx[0]==0x20) { assert(wel);wel=false;memset(memory+(offset&~4095U),255,4096);busy_until=t+250000; }
        else if(tx[0]==0x02) { assert(wel && t>=busy_until);wel=false;for(unsigned i=4;i<n;i++) memory[offset+i-4]&=tx[i];busy_until=t+3000; }
        else assert(!"Unexpected SPI opcode");
    }
    return IO_OK;
}
static void emit(void *p,const char *text) {
    (void)p;if(rtos_uart_write(text)) return;
    fputs(text,stdout);fflush(stdout);
    if(strstr(text,"type=IMPACT")) impact_seen=true;
    const char *lid_stat=strstr(text,"STAT name=lid n=");
    if(lid_stat) { assert(strtoul(lid_stat+strlen("STAT name=lid n="),NULL,10)>0);lid_progress=true; }
    if(strstr(text,"DONE suite_finished")) {
        input="verify\nlog\nos bench\nos pi mutex\nos pi binary\nos queue\nos queue block\nos starve\ntasks\n";
        input_at=0;done=true;
    }
    const char *number=strstr(text," wait_us=");
    if(strstr(text,"PI kind=mutex")) { assert(strstr(text,"low_effective_priority=3"));mutex_seen=true;mutex_wait=strtoull(number+9,NULL,10); }
    if(strstr(text,"PI kind=binary")) { assert(strstr(text,"low_effective_priority=1"));binary_seen=true;binary_wait=strtoull(number+9,NULL,10); }
    if(strstr(text,"QUEUE_TEST")) { assert(strstr(text,"accepted=4") && strstr(text,"lost_or_timeout=28") && strstr(text,"drained=4"));queue_seen=true; }
    if(strstr(text,"STARVATION")) { assert(strstr(text,"idle_cpu_us=0"));starve_seen=true; }
    if(strstr(text,"END_TASKS")) {
        assert(done && impact_seen && impact_during_flash && lid_progress);
        assert(mutex_seen && binary_seen && queue_seen && starve_seen);
        assert(binary_wait>mutex_wait+20000);
#ifdef LR4_HOST_STALE_READY
        assert(stale_cache_injections==3);
        puts("HOST_STALE_READY PASS: actual kernel survived zero, ghost and full cached bitmaps");
#endif
        puts("HOST_RTOS_LOGIC PASS: product sampled during Flash; PI inheritance, queue accounting and starvation checked. No MCU timing claims.");
        fflush(stdout);_Exit(0);
    }
}
void board_uart_send_frame(const char *text) {
#ifdef LR4_HOST_SLOW_TX
    char held[192];size_t n=strlen(text);assert(n<sizeof(held));memcpy(held,text,n+1);
#ifdef LR4_HOST_EARLY_FREE
    extern void lr4_host_release_slot_early(const char *);
    lr4_host_release_slot_early(text);
#endif
    /* The real transmitter owns the pool slot until physical TC. Let other
     * real FreeRTOS tasks run before consuming the bytes in this fixture. */
    vTaskDelay(2);
    assert(memcmp(held,text,n+1)==0 && "TX payload changed before TC");
#endif
    emit(NULL,text);
}
void board_emergency_write(const char *text) { fputs(text,stderr);fflush(stderr);if(strstr(text,"FATAL")) _Exit(3); }
static bool receive(void *p,RxByte *byte) {
#ifdef LR4_HOST_STALE_READY
    if(stale_cache_injections<3) {
        static const UBaseType_t stale[]={0,16,31};
        taskENTER_CRITICAL();
        uxTopReadyPriority=stale[stale_cache_injections++];
        taskEXIT_CRITICAL();
        taskYIELD();
    }
#endif
    (void)p;if(!input[input_at]) return false;
    *byte=(RxByte){(uint32_t)metrics_now_us(NULL),(uint8_t)input[input_at++],1};++received_total;return true;
}
static void probe(void *p,Probe kind,bool on) {
    (void)p;if(kind==PROBE_LONG) { long_active=on;if(on) { long_at=metrics_now_us(NULL);probe_sent=false; } }
}
static bool take_event(void *p,uint64_t *occurred) {
    (void)p;if(long_active && !probe_sent && metrics_now_us(NULL)-long_at>=10000) { *occurred=long_at+10000;probe_sent=true;return true; }return false;
}
int main(void) {
    memset(memory,255,sizeof(memory));(void)metrics_now_us(NULL);
    static const LabIo base={.context=NULL,.i2c={NULL,registers,write_reg},.spi={NULL,spi,millis,delay_ms},
        .millis=millis,.delay_ms=delay_ms,.read_adc=adc,.lid_is_open=lid,.set_lid_led=led,
        .serial_write=emit,.start_gpio_i2c=i2c_start,.prefer_gpio_i2c=true};
    static const RecorderIo io={.base=&base,.now_us=metrics_now_us,.receive=receive,.take_probe_event=take_event,.probe=probe,
        .rx_dropped=zero,.rx_overruns=zero,.event_dropped=zero,.stack_used=zero,.heap_attempts=zero,
        .build_id="HOST-RTOS-LOGIC",.domain="HOST_LOGIC_NOT_MCU"};
    recorder_init(&app,&io);rtos_start(&app);
    return 1;
}
