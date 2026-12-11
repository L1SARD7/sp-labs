"""Test production byte-SPI and its CS wrapper against a register model.

The model checks framing, faults and preemption semantics; it is not an MCU
timing measurement. Linked ARM byte accesses are checked separately.
"""
from pathlib import Path
import json
import subprocess

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/host-spi-poll8';OUT.mkdir(parents=True,exist_ok=True)
source=(ROOT/'firmware/Platform/spi_poll8.c').read_text().replace('#include "spi_poll8.h"','')
source=source.replace('spi->SR','model_status(spi)')
source=source.replace('*(volatile uint8_t *)&spi->DR=out[i];','model_write8(spi,out[i]);')
source=source.replace('*(volatile uint8_t *)&spi->DR;','model_read8(spi);')
board=(ROOT/'firmware/Platform/board.c').read_text()
start=board.index('static IoStatus spi_exchange(');end=board.index('{',start)+1;depth=1
while depth:
    depth+=(board[end]=='{')-(board[end]=='}');end+=1
wrapper=board[start:end]
prefix=r'''
#include <assert.h>
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include "transport.h"
enum { SPI_SR_RXNE=1, SPI_SR_TXE=2, SPI_SR_MODF=32, SPI_SR_OVR=64,
       SPI_SR_BSY=128,SPI_SR_FRE=256,SPI_CR1_SPE=64,SPI_CR2_FRXTH=4096 };
typedef struct { uint32_t CR1,CR2,SR,DR; } SPI_TypeDef;
static SPI_TypeDef controller;
#define SPI1 (&controller)
enum { BUS_TIMEOUT_MS=15,FLASH_GPIO=7,FLASH_CS=1,GPIO_PIN_RESET=0,GPIO_PIN_SET=1 };
typedef struct { bool spi_ready; } StmBoard;
static uint32_t tick,error_flag;
static unsigned writes,reads,status_reads,selected,cs_low,cs_high,fail_at,clock_completion_hits;
static uint8_t sent[1024],response;
static bool active,stuck_tx,stuck_rx,stuck_busy,late_ready;
static bool completion_on_clock,clock_completion_armed,hardware_ready;
static uint32_t HAL_GetTick(void) {
 if(clock_completion_armed) {
  tick+=25;hardware_ready=true;clock_completion_armed=false;++clock_completion_hits;
 }
 return tick++;
}
static uint32_t model_status(SPI_TypeDef *spi) {
 assert(spi==SPI1);++status_reads;
 if(active && late_ready) { tick+=25;late_ready=false; }
 const bool ready=active && !stuck_rx && (!completion_on_clock || hardware_ready);
 if(active && completion_on_clock && !hardware_ready) clock_completion_armed=true;
 return (stuck_tx ? 0U : SPI_SR_TXE) |
  (ready ? SPI_SR_RXNE : 0U) |
  (active || stuck_busy ? SPI_SR_BSY : 0U) |
  (fail_at && writes>=fail_at ? error_flag : 0U);
}
static void model_write8(SPI_TypeDef *spi,uint8_t byte) {
 assert(spi==SPI1 && selected && !active && writes<sizeof(sent));
 assert((spi->CR1&SPI_CR1_SPE) && (spi->CR2&SPI_CR2_FRXTH));
 sent[writes++]=byte;response=byte^0x5a;active=true;hardware_ready=false;
}
static uint8_t model_read8(SPI_TypeDef *spi) {
 assert(spi==SPI1 && selected && active && !stuck_rx);++reads;active=false;return response;
}
static void HAL_GPIO_WritePin(unsigned gpio,unsigned pin,unsigned level) {
 assert(gpio==FLASH_GPIO && pin==FLASH_CS);
 if(level==GPIO_PIN_RESET) { assert(!selected);selected=1;++cs_low; }
 else { assert(selected);selected=0;++cs_high; }
}
'''
checks=r'''
static void reset(void) {
 controller=(SPI_TypeDef){0};tick=0;error_flag=0;
 writes=reads=status_reads=selected=cs_low=cs_high=fail_at=0;
 active=stuck_tx=stuck_rx=stuck_busy=late_ready=false;memset(sent,0,sizeof(sent));
 completion_on_clock=clock_completion_armed=hardware_ready=false;clock_completion_hits=0;
}
int main(void) {
 StmBoard board={true};uint8_t out[257],in[257];
 for(unsigned i=0;i<sizeof(out);++i)out[i]=(uint8_t)i;
 reset();memset(in,0,sizeof(in));
 assert(spi_exchange(&board,out,in,sizeof(out))==IO_OK);
 assert(writes==257 && reads==257 && cs_low==1 && cs_high==1 && !selected);
 for(unsigned i=0;i<257;i++)assert(sent[i]==out[i] && in[i]==(uint8_t)(out[i]^0x5a));
 /* Same input/output buffer remains valid: the next byte is not overwritten
  * until its original TX value was sent. */
 reset();uint8_t alias[]={0x9f,0,0,0};
 assert(spi_exchange(&board,alias,alias,sizeof(alias))==IO_OK);
 assert(sent[0]==0x9f && sent[1]==0 && alias[0]==(0x9f^0x5a));
 /* CPU resumed after the deadline, with the requested byte already ready.
  * Readiness-first polling accepts real data, unlike an unconditional final
  * HAL tick check after completing the byte. Timeout remains15 for waiting. */
 reset();late_ready=true;
 assert(spi_exchange(&board,out,in,1)==IO_OK && tick>15 && reads==1 && !selected);
 /* The first SR sample says not ready. Preemption in the later clock read
  * completes the byte and advances 25ms. A timeout based on that stale SR
  * sample loses a completed byte. Clock-before-SR must accept the real data. */
 reset();completion_on_clock=true;
 assert(spi_exchange(&board,out,in,1)==IO_OK && "stale SPI status after preemption");
 assert(clock_completion_hits==1 && tick>15 && reads==1 && !selected && in[0]==(uint8_t)(out[0]^0x5a));
 reset();stuck_tx=true;
 assert(spi_exchange(&board,out,in,1)==IO_TIMEOUT && writes==0 && tick>=15 && !selected);
 reset();stuck_rx=true;
 assert(spi_exchange(&board,out,in,2)==IO_TIMEOUT && writes==1 && reads==0 && !selected);
 reset();stuck_busy=true;
 assert(spi_exchange(&board,out,in,1)==IO_TIMEOUT && reads==1 && !selected);
 reset();tick=UINT32_MAX-5;stuck_tx=true;
 assert(spi_exchange(&board,out,in,1)==IO_TIMEOUT && tick<32 && !selected);
 for(unsigned bit=0;bit<3;bit++) {
  reset();fail_at=2;error_flag=bit==0 ? SPI_SR_OVR : bit==1 ? SPI_SR_MODF : SPI_SR_FRE;
  memset(in,0xa5,sizeof(in));
  assert(spi_exchange(&board,out,in,3)==IO_BUS && writes==2 && reads==1 && !selected);
  assert(in[0]==(uint8_t)(out[0]^0x5a) && in[1]==0xa5 && in[2]==0xa5);
 }
 reset();board.spi_ready=false;
 assert(spi_exchange(&board,out,in,1)==IO_BUS && !cs_low && !writes);
 reset();board.spi_ready=true;
 assert(spi_exchange(&board,out,in,0)==IO_OK && !writes && cs_low==1 && cs_high==1);
 puts("HOST_SPI_POLL8 PASS: 257 byte frames/one CS, aliasing, delayed-ready byte, stale-status preemption race, TX/RX/BSY timeouts, tick wrap, bus errors, no partial success and CS release; not MCU timing");
}
'''
generated=OUT/'spi-poll8-model.c';generated.write_text(prefix+source+wrapper+checks)
subprocess.run(['gcc','-std=c11','-O1','-Wall','-Wextra','-Werror','-Ifirmware/Contracts',
                str(generated),'-o',str(OUT/'spi-poll8-model')],cwd=ROOT,check=True)
run=subprocess.run([str(OUT/'spi-poll8-model')],capture_output=True,text=True)
(OUT/'valid.log').write_text(run.stdout+run.stderr)
if run.returncode:raise SystemExit(run.stdout+run.stderr)
for name in ['spi_poll8.c','spi_poll8.h']:
    assert (ROOT/'firmware/Platform'/name).read_bytes()==(ROOT/'baseline/lab3-control/firmware/Platform'/name).read_bytes()
(OUT/'result.json').write_text(json.dumps({'domain':'HOST_REGISTER_MODEL_NOT_MCU','status':'PASS',
 'paired_spi_sources_identical':True,'timeout_ms':15,'access_width_bytes':1,
 'checks':['framing and CS','preemption after completion','clock/status snapshot race after preemption','real timeout/fault rejection','no partial success','clock wrap','aliasing'],
 'mcu_timing_and_baseline_claims':False},indent=2)+'\n')
print(run.stdout,end='')
