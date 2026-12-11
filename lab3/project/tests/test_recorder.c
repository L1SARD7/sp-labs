/* Deterministic HOST model. Its virtual times are NOT MCU measurements. */
#include "recorder.h"
#include "nor.h"
#include <assert.h>
#include <limits.h>
#include <stdio.h>
#include <string.h>

enum { FLASH_BASE = 0x7FD000, FLASH_SIZE = 12288, RX_SIZE = 128 };
typedef struct {
    uint64_t now, busy_until, event_due, event_at, next_rx;
    uint8_t memory[FLASH_SIZE];
    RxByte rx[RX_SIZE];
    unsigned head, tail, dropped, event_dropped, random, flood_left;
    int program_budget;
    bool wel, open, led, event_pending, stress, disable_generator;
    IoStatus i2c_status;
    uint16_t adc;
    int16_t x_raw, z_raw;
    char console[16384];
    size_t used;
    FILE *capture;
} Fake;

static void enqueue(Fake *f, uint8_t byte, uint8_t source)
{
    const unsigned next = (f->head + 1U) % RX_SIZE;
    if (next == f->tail) { ++f->dropped; return; }
    f->rx[f->head] = (RxByte){(uint32_t)f->now, byte, source};
    f->head = next;
}

static void advance(Fake *f, uint64_t us)
{
    const uint64_t end = f->now + us;
    if (f->event_due && f->event_due <= end) {
        if (f->event_pending) { ++f->event_dropped; }
        else { f->event_at = f->event_due; f->event_pending = true; }
        f->event_due = 0;
    }
    static const char command[] = "status\n";
    while (f->flood_left && f->next_rx <= end) {
        f->now = f->next_rx;
        enqueue(f, (uint8_t)command[(280U - f->flood_left) % 7U], 1);
        --f->flood_left;
        f->next_rx += 87;
    }
    f->now = end;
}

static Fake fixture(void)
{
    Fake f = {.program_budget = INT_MAX, .adc = 2048, .z_raw = 8192, .random = 0x5EED0030};
    memset(f.memory, 255, sizeof(f.memory));
    return f;
}
static uint64_t now_us(void *ctx) { return ((Fake *)ctx)->now; }
static uint32_t millis(void *ctx) { return (uint32_t)(((Fake *)ctx)->now / 1000U); }
static void delay(void *ctx, uint32_t ms) { advance(ctx, (uint64_t)ms * 1000U); }
static uint32_t drops(void *ctx) { return ((Fake *)ctx)->dropped; }
static uint32_t event_drops(void *ctx) { return ((Fake *)ctx)->event_dropped; }
static uint32_t zero(void *ctx) { (void)ctx; return 0; }
static bool lid(void *ctx) { return ((Fake *)ctx)->open; }
static void led(void *ctx, bool on) { ((Fake *)ctx)->led = on; }
static IoStatus start(void *ctx) { return ((Fake *)ctx)->i2c_status; }
static IoStatus adc(void *ctx, uint16_t *raw)
{ Fake *f = ctx; advance(f, 10); *raw = f->adc; return IO_OK; }
static void serial(void *ctx, const char *line)
{
    Fake *f = ctx;
    const size_t length = strlen(line);
    if (f->used + length < sizeof(f->console)) {
        memcpy(f->console + f->used, line, length + 1);
        f->used += length;
    }
    if (f->capture) { fputs(line, f->capture); }
    advance(f, (length * 10000000ULL + 115199U) / 115200U);
}
static IoStatus i2c_read(void *ctx, uint8_t addr, uint8_t reg, uint8_t *bytes, size_t n)
{
    Fake *f = ctx;
    advance(f, 200U + n * 100U);
    if (f->i2c_status != IO_OK) { return f->i2c_status; }
    assert(addr == 0x68);
    if (reg == 0x75) { assert(n == 1); bytes[0] = 0x68; }
    else {
        assert(reg == 0x3B && n == 6);
        bytes[0] = (uint16_t)f->x_raw >> 8; bytes[1] = (uint8_t)f->x_raw;
        bytes[2] = bytes[3] = 0;
        bytes[4] = (uint16_t)f->z_raw >> 8; bytes[5] = (uint8_t)f->z_raw;
    }
    return IO_OK;
}
static IoStatus i2c_write(void *ctx, uint8_t addr, uint8_t reg, uint8_t value)
{
    Fake *f = ctx; advance(f, 300);
    assert(addr == 0x68 && ((reg == 0x6B && value == 0) || (reg == 0x1C && (value == 0 || value == 8))));
    return f->i2c_status;
}
static IoStatus spi(void *ctx, const uint8_t *tx, uint8_t *rx, size_t length)
{
    Fake *f = ctx;
    advance(f, (length * 8000000ULL + 374999U) / 375000U);
    memset(rx, 0xFF, length);
    if (tx[0] == 0x9F) { assert(length == 4); rx[1]=0xEF; rx[2]=0x40; rx[3]=0x17; }
    else if (tx[0] == 0x05) { rx[1] = (f->wel ? 2U : 0U) | (f->now < f->busy_until ? 1U : 0U); }
    else if (tx[0] == 0x06) { assert(f->now >= f->busy_until); f->wel = true; }
    else {
        assert(length >= 4);
        const uint32_t address = ((uint32_t)tx[1]<<16) | ((uint32_t)tx[2]<<8) | tx[3];
        assert(address >= FLASH_BASE && address + length - 4U <= FLASH_BASE + FLASH_SIZE);
        const unsigned index = address - FLASH_BASE;
        if (tx[0] == 0x03) { memcpy(rx + 4, f->memory + index, length - 4); }
        else if (tx[0] == 0x20) {
            assert(f->wel && f->now >= f->busy_until);
            memset(f->memory + (index & ~4095U), 255, 4096);
            f->wel = false; f->busy_until = f->now + 120000;
        } else {
            assert(tx[0] == 0x02 && f->wel && f->now >= f->busy_until);
            assert((address & 255U) + length - 4U <= 256U);
            f->wel = false;
            for (unsigned i = 4; i < length; ++i) {
                if (!f->program_budget) { return IO_TIMEOUT; }
                --f->program_budget;
                f->memory[index + i - 4] &= tx[i];
            }
            f->busy_until = f->now + 1000;
        }
    }
    return IO_OK;
}
static bool receive(void *ctx, RxByte *byte)
{
    Fake *f = ctx;
    if (f->head == f->tail) { return false; }
    *byte = f->rx[f->tail]; f->tail = (f->tail + 1U) % RX_SIZE;
    return true;
}
static bool take_event(void *ctx, uint64_t *at)
{
    Fake *f = ctx;
    if (!f->event_pending) { return false; }
    *at = f->event_at; f->event_pending = false;
    return true;
}
static void probe(void *ctx, Probe channel, bool high)
{
    Fake *f = ctx;
    if (channel == PROBE_STRESS) { f->stress = high; }
    if (channel == PROBE_LONG && high && f->stress && !f->disable_generator) {
        f->random = f->random * 1664525U + 1013904223U;
        f->event_due = f->now + 5000U + f->random % 100000U;
        f->flood_left = 280;
        f->next_rx = f->now + 87;
    }
}
static LabIo base_api(Fake *f)
{
    return (LabIo){.context=f, .i2c={f,i2c_read,i2c_write}, .spi={f,spi,millis,delay},
        .millis=millis,.delay_ms=delay,.read_adc=adc,.lid_is_open=lid,.set_lid_led=led,
        .serial_write=serial,.start_gpio_i2c=start};
}
static RecorderIo api(const LabIo *base)
{
    return (RecorderIo){.base=base,.now_us=now_us,.receive=receive,.take_probe_event=take_event,
        .probe=probe,.rx_dropped=drops,.rx_overruns=zero,.event_dropped=event_drops,
        .stack_used=zero,.heap_attempts=zero,.build_id="host-test",.domain="HOST_MODEL"};
}
static void run(Recorder *app, Fake *f, uint64_t duration_us)
{
    const uint64_t end = f->now + duration_us;
    while (f->now < end) { recorder_step(app); advance(f, 1000); }
}
static unsigned events(const Journal *j, EventKind kind)
{
    unsigned count=0;
    for (unsigned i=0; i<j->count; ++i) { Event e; assert(journal_get(j,i,&e)); count += e.kind==kind; }
    return count;
}

static void test_journal(void)
{
    Jitter jitter={0};
    jitter_add(&jitter,1000,20000,0);
    jitter_add(&jitter,20900,20000,0);
    assert(jitter.min==-100 && jitter.max==-100 && jitter.count==1);
    Journal j; journal_clear(&j);
    assert(crc32_bytes((const uint8_t *)"123456789",9)==0xCBF43926);
    for (unsigned i=1; i<=40; ++i) { journal_append(&j,((uint64_t)UINT32_MAX+1U)+i,EVENT_IMPACT,-(int32_t)i); }
    assert(j.count==32 && j.sequence==40);
    for (unsigned i=0; i<32; ++i) {
        Event e; assert(journal_get(&j,i,&e));
        assert(e.sequence==i+9 && e.time_ms==((uint64_t)UINT32_MAX+1U)+i+9 && e.value==-(int32_t)(i+9));
    }
    Event e; assert(!journal_get(&j,32,&e));
    j.records[j.head][3]^=1; assert(!journal_get(&j,0,&e));
}
static void test_snapshot(void)
{
    Fake f=fixture(); LabIo base=base_api(&f); Snapshot saved={.active=-1};
    Journal j; journal_clear(&j); journal_append(&j,10,EVENT_LID,1);
    assert(snapshot_save(&saved,&base.spi,&j)==IO_OK && saved.generation==1);
    Fake good=f;
    journal_append(&j,20,EVENT_IMPACT,2200);
    /* Every byte boundary, including a torn four-byte commit. */
    for (int cut=0; cut<SNAPSHOT_BYTES; ++cut) {
        f=good; f.program_budget=cut;
        Snapshot attempt=saved;
        assert(snapshot_save(&attempt,&base.spi,&j)==IO_TIMEOUT);
        Snapshot recovered={0};
        assert(snapshot_scan(&recovered,&base.spi)==IO_OK);
        assert(recovered.active==saved.active && recovered.generation==1 && recovered.last_count==1);
    }
    f=good;
    assert(snapshot_save(&saved,&base.spi,&j)==IO_OK && saved.generation==2);
    Snapshot recovered={0}; assert(snapshot_scan(&recovered,&base.spi)==IO_OK && recovered.generation==2);
    f.memory[4096+20]^=1;
    assert(snapshot_scan(&recovered,&base.spi)==IO_OK && recovered.generation==1);
}
static void test_requirements(void)
{
    Fake f=fixture(); LabIo base=base_api(&f); RecorderIo io=api(&base); Recorder app;
    recorder_init(&app,&io); recorder_command(&app,"auto off");
    assert(app.mpu_status==IO_OK && app.ntc_status==IO_OK && app.flash_status==IO_OK);
    f.z_raw=0; f.x_raw=15565; run(&app,&f,50000); assert(events(&app.journal,EVENT_IMPACT)==0);
    f.x_raw=18022; run(&app,&f,200000); assert(events(&app.journal,EVENT_IMPACT)==1);
    f.x_raw=8192; run(&app,&f,50000); f.x_raw=18022; run(&app,&f,50000);
    assert(events(&app.journal,EVENT_IMPACT)==2);
    f.adc=1618; run(&app,&f,3500000); assert(events(&app.journal,EVENT_TEMPERATURE)==1);
    run(&app,&f,2000000); assert(events(&app.journal,EVENT_TEMPERATURE)==1);
    f.adc=2048; run(&app,&f,1100000); f.adc=3133; run(&app,&f,3500000);
    assert(events(&app.journal,EVENT_TEMPERATURE)==2);
    f.open=true; run(&app,&f,10000); f.open=false; run(&app,&f,100000);
    assert(events(&app.journal,EVENT_LID)==0);
    f.open=true; run(&app,&f,100000); assert(events(&app.journal,EVENT_LID)==1 && f.led);
    run(&app,&f,100000); assert(events(&app.journal,EVENT_LID)==1);
    f.i2c_status=IO_NACK; run(&app,&f,150000); assert(events(&app.journal,EVENT_SENSOR_FAULT)==1);
    const unsigned samples=app.stats[TASK_NTC].count; run(&app,&f,1500000);
    assert(app.stats[TASK_NTC].count>samples);
    f.i2c_status=IO_OK; run(&app,&f,100000); assert(events(&app.journal,EVENT_SENSOR_RECOVERED)==1);
    f.used=0; f.console[0]=0; recorder_command(&app,"log"); recorder_command(&app,"status");
    assert(strstr(f.console,"LOG_BEGIN") && strstr(f.console,"LOG_END") && strstr(f.console,"mpu=OK"));
    for (unsigned i=0;i<100;++i) { enqueue(&f,'a',0); }
    enqueue(&f,'\n',0); run(&app,&f,100000); assert(app.command_too_long==1);
}
static void test_blocking_model(const char *capture)
{
    Fake f=fixture(); LabIo base=base_api(&f); RecorderIo io=api(&base); Recorder app;
    if (capture) { f.capture=fopen(capture,"w"); assert(f.capture); }
    recorder_init(&app,&io); recorder_command(&app,"auto off");
    recorder_scenario(&app,3,0); run(&app,&f,54000000);
    assert(app.probe_count==35 && app.reaction.count==35 && app.reaction.max>100000);
    assert(app.imu_jitter.missed>0 && f.dropped>0 && !f.event_dropped);
    assert(app.stats[TASK_STORAGE].count==35 && app.command_count>0);
    recorder_report(&app);
    printf("HOST_MODEL S3: probes=%u max_latency_us=%u missed=%u rx_dropped=%u (virtual time)\n",
           app.probe_count,app.reaction.max,app.imu_jitter.missed,f.dropped);
    if (f.capture) { fclose(f.capture); }
}
static void test_time_and_soak(void)
{
    Fake f=fixture(); f.now=((uint64_t)UINT32_MAX-10U)*1000U;
    LabIo base=base_api(&f); RecorderIo io=api(&base); Recorder app;
    recorder_init(&app,&io); recorder_command(&app,"auto off");
    recorder_command(&app,"fault timeout"); run(&app,&f,3500000);
    assert(events(&app.journal,EVENT_SENSOR_FAULT)==1 && events(&app.journal,EVENT_SENSOR_RECOVERED)==1);
    recorder_scenario(&app,2,0); run(&app,&f,3600000000ULL);
    assert(app.stats[TASK_IMU].count>100000 && app.stats[TASK_NTC].count>=3599);
    assert(app.snapshot.generation>=359 && app.flash_status==IO_OK);
    Snapshot scan={0}; assert(snapshot_scan(&scan,&base.spi)==IO_OK && scan.generation==app.snapshot.generation);
}
static void test_fixture_selftest(void)
{
    for (unsigned failure = 0; failure < 2; ++failure) {
        Fake f=fixture(); f.disable_generator=failure != 0;
        LabIo base=base_api(&f); RecorderIo io=api(&base); Recorder app;
        recorder_init(&app,&io);
        if (failure) {
            const char *manual="status\n";
            for (const char *p=manual; *p; ++p) { enqueue(&f,(uint8_t)*p,0); }
        }
        assert(recorder_fixture_selftest(&app) == (failure == 0));
        assert(app.automatic == (failure == 0));
        assert(app.scenario == 1 && app.probe_count == 0 && app.command_count == 0);
        assert(!f.stress && app.snapshot.generation == 1);
        assert(app.command_used[0] == 0 && app.command_used[1] == 0);
        assert(strstr(f.console,failure ? "result=FAIL" : "result=PASS"));
        if (failure) {
            assert(app.phase_end == UINT64_MAX);
            assert(strstr(f.console,"AUTO_PAUSED fixture_check=FAIL"));
        } else {
            assert(app.phase_end - app.phase_start == 60000000);
        }
    }
}

static void console_input(Recorder *app, Fake *f, const char *input, uint8_t source)
{
    for (const unsigned char *p=(const unsigned char *)input; *p; ++p) { enqueue(f,*p,source); }
    run(app,f,150000);
}

static void test_console_input(void)
{
    Fake f=fixture(); LabIo base=base_api(&f); RecorderIo io=api(&base); Recorder app;
    recorder_init(&app,&io); recorder_command(&app,"auto off");
    f.used=0;f.console[0]=0;
    recorder_console_ready(&app);
    assert(strstr(f.console,"CONSOLE_READY input_echo=ON backspace=ON"));
    console_input(&app,&f,"  STATUS  \r\n",0);
    assert(app.command_count==1 && strstr(f.console,"CMD received=\"status\""));
    assert(strstr(f.console,"STATUS t_us="));
    console_input(&app,&f,"statux\177s\r",0);
    assert(app.command_count==2 && strstr(f.console,"\b \b"));
    console_input(&app,&f,"STATXX\b\bUS\n",0);
    assert(app.command_count==3);
    console_input(&app,&f,"\033[200~log\033[201~\r",0);
    assert(app.command_count==4 && strstr(f.console,"LOG_BEGIN"));
    console_input(&app,&f,"st\033[Datus\n",0);
    assert(app.command_count==5);
    console_input(&app,&f,"wrong\025  auto\t  off  \n",0);
    assert(app.command_count==6 && strstr(f.console,"CMD received=\"auto off\""));
    console_input(&app,&f,"\321\201\321\202\320\260\321\202\321\203\321\201\n",0);
    assert(app.command_count==6 && strstr(f.console,"ERROR: use the English keyboard layout."));
    console_input(&app,&f,"nosuchcommand\r",0);
    assert(app.command_count==7 && strstr(f.console,"CMD received=\"nosuchcommand\"\r\nHELP"));
    /* Source 1 does not acquire human-console case folding, trimming or echo. */
    f.used=0;f.console[0]=0;
    console_input(&app,&f,"STATUS\n",1);
    assert(strstr(f.console,"HELP") && !strstr(f.console,"CMD received="));
    f.used=0;f.console[0]=0;
    console_input(&app,&f,"status\n",1);
    assert(strstr(f.console,"STATUS t_us=") && !strstr(f.console,"HELP"));
    console_input(&app,&f,"st",0);
    console_input(&app,&f,"status\n",1);
    console_input(&app,&f,"atus\n",0);
    assert(!strcmp(app.commands[0],"status"));
    char oversized[102]; memset(oversized,'a',100);oversized[100]='\n';oversized[101]=0;
    console_input(&app,&f,oversized,0);
    assert(app.command_too_long==1 && strstr(f.console,"ERROR: command too long"));
}

int main(int argc,char **argv)
{
    test_journal(); test_snapshot(); test_requirements();
    test_blocking_model(argc==2?argv[1]:NULL); test_time_and_soak(); test_fixture_selftest();
    test_console_input();
    puts("Lab 3 HOST tests: 7 suites PASS (journal/CRC, 792 cuts, FR, blocking model, wrap/virtual 1h, fixture auto gate, human console)");
    return 0;
}
