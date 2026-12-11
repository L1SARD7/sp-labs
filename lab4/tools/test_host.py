"""Run device, immutable snapshot, real FreeRTOS POSIX and UART IRQ logic tests.

HOST_LOGIC results are never STM32 timings or MCU stack measurements.
"""
from pathlib import Path
import json
import os
import re
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/host'
OUT.mkdir(parents=True,exist_ok=True)
CC=os.environ.get('HOST_CC','gcc')

def run(command, log, timeout=45):
    result=subprocess.run(command,cwd=ROOT,capture_output=True,text=True,timeout=timeout)
    (OUT/log).write_text(result.stdout+result.stderr,encoding='utf-8')
    if result.returncode:
        print(result.stdout[-4000:]);print(result.stderr[-4000:]);
        raise SystemExit(f'Failed {log}: {result.returncode}')
    return result.stdout

base=[CC,'-std=c11','-g','-O1','-Wall','-Wextra','-ffunction-sections','-fdata-sections',
      '-Ifirmware/App','-Ifirmware/Devices','-Ifirmware/Contracts','-Wl,--gc-sections']
device=['firmware/Devices/'+n+'.c' for n in ('mpu6050','ntc','w25q64','nor')]
device+=['firmware/Contracts/transport.c','firmware/App/lab2.c','firmware/App/lid.c']
run(base+['tests/test_lab2.c']+device+['-lm','-o',str(OUT/'devices')],'devices-build.log')
run([str(OUT/'devices')],'devices.log')
run(base+['tests/test_snapshot_frozen.c','firmware/App/snapshot.c','firmware/App/journal.c',
          'firmware/Devices/nor.c','-o',str(OUT/'snapshot')],'snapshot-build.log')
run([str(OUT/'snapshot')],'snapshot.log')
run([sys.executable,'tools/test_metrics_irq.py'],'metrics-rx.log')
run([sys.executable,'tools/test_irqmask.py'],'irqmask-model.log')
run([sys.executable,'tools/test_spi_poll8.py'],'spi-poll8-model.log')
run([sys.executable,'tools/test_timer_setup.py'],'timer-setup-model.log')
run([sys.executable,'tools/test_ready_diagnostic.py'],'ready-diagnostic.log')

# Compile the exact production IRQ body against a register model. Verify that
# a stale TC flag cannot prematurely acknowledge the last transmitted byte.
source=(ROOT/'firmware/Platform/board.c').read_text()
begin=source.index('void board_uart_tx_irq(void)')
brace=source.index('{',begin); depth=1;end=brace+1
while depth:
    depth+=(source[end]=='{')-(source[end]=='}');end+=1
body=source[begin:end]
prefix='''#include <assert.h>
#include <stdint.h>
typedef struct { uint32_t CR1,ISR,TDR,ICR; } FakeUart;
static FakeUart uart;
#define USART2 (&uart)
#define USART_CR1_TXEIE_TXFNFIE 1U
#define USART_CR1_TCIE 2U
#define USART_ISR_TXE_TXFNF 4U
#define USART_ISR_TC 8U
#define USART_ICR_TCCF 16U
#define CLEAR_BIT(a,b) ((a)&=~(b))
#define SET_BIT(a,b) ((a)|=(b))
static const char *uart_tx_data;
static uint16_t uart_tx_left;
static unsigned completions;
static void rtos_uart_complete_from_isr(void) { ++completions; }
'''
test='''
int main(void) {
    uart_tx_data="AB";uart_tx_left=2;uart.CR1=1U|32U;uart.ISR=4U|8U;
    board_uart_tx_irq();assert(uart.TDR=='A' && uart_tx_left==1 && completions==0);
    uart.ISR=4U|8U;board_uart_tx_irq();
    assert(uart.TDR=='B' && !uart_tx_left && completions==0);
    assert((uart.CR1&3U)==2U && (uart.CR1&32U));
    uart.ISR=4U;board_uart_tx_irq();assert(completions==0);
    uart.ISR=4U|8U;board_uart_tx_irq();assert(completions==1 && !(uart.CR1&3U));
    board_uart_tx_irq();assert(completions==1);
    return 0;
}
'''
(OUT/'uart_irq_test.c').write_text(prefix+body+test)
run([CC,'-std=c11','-Wall','-Wextra','-Werror',str(OUT/'uart_irq_test.c'),'-o',str(OUT/'uart-irq')],'uart-build.log')
run([str(OUT/'uart-irq')],'uart.log')

kernel='firmware/Middlewares/FreeRTOS/'
portable=kernel+'portable/ThirdParty/GCC/Posix/'
flags=['-D_GNU_SOURCE','-DLR4_HOST','-DLAB4_RTOS','-DLR4_DIAGNOSTICS','-DLR4_SCENARIO_SECONDS=2',
       '-Itests/host_support','-Ifirmware/RTOS','-Ifirmware/Platform','-I'+kernel+'include','-I'+portable]
app=['firmware/App/'+n+'.c' for n in ('recorder','journal','lid','performance','snapshot','text')]
sources=['tests/host_rtos.c','firmware/RTOS/rtos_app.c']+app+device[:4]+['firmware/Contracts/transport.c']
sources+=[kernel+n+'.c' for n in ('tasks','queue','list')]+[portable+'port.c',portable+'utils/wait_for_event.c']
run(base+flags+sources+['-pthread','-lm','-o',str(OUT/'rtos-logic')],'rtos-build.log')
output=run([str(OUT/'rtos-logic')],'rtos-logic.log',timeout=15)
assert 'HOST_RTOS_LOGIC PASS' in output
run(base+flags+['-DportREMOVE_STATIC_QUALIFIER','-DLR4_HOST_STALE_READY']+sources+
    ['-pthread','-lm','-o',str(OUT/'rtos-stale-ready')],'rtos-stale-build.log')
stale=run([str(OUT/'rtos-stale-ready')],'rtos-stale-ready.log',timeout=15)
assert 'HOST_STALE_READY PASS' in stale and 'HOST_RTOS_LOGIC PASS' in stale
slow_flags=flags+['-DLR4_HOST_SLOW_TX']
run(base+slow_flags+sources+['-pthread','-lm','-o',str(OUT/'rtos-slow-tx')],'rtos-slow-tx-build.log')
slow=run([str(OUT/'rtos-slow-tx')],'rtos-slow-tx.log',timeout=15)
assert 'HOST_RTOS_LOGIC PASS' in slow
# Negative control: free the static slot after the simulated transmitter has
# captured its original payload but before TC. This must expose reuse.
early=(OUT/'rtos-early-free.c')
early.write_text((ROOT/'firmware/RTOS/rtos_app.c').read_text()+'''
void lr4_host_release_slot_early(const char *data) {
    uint32_t mask=rtos_lock();
    for(unsigned i=0;i<5;i++) if(tx_frames[i].bytes==data) tx_slots&=~(1U<<i);
    rtos_unlock(mask);
}
''')
early_sources=[str(early) if s=='firmware/RTOS/rtos_app.c' else s for s in sources]
run(base+slow_flags+['-DLR4_HOST_EARLY_FREE']+early_sources+
    ['-pthread','-lm','-o',str(OUT/'rtos-early-free')],'rtos-early-free-build.log')
bad=subprocess.run([str(OUT/'rtos-early-free')],cwd=ROOT,capture_output=True,text=True,timeout=15)
(OUT/'rtos-early-free.log').write_text(bad.stdout+bad.stderr)
assert bad.returncode!=0 and 'TX payload changed before TC' in bad.stderr
result={'domain':'HOST_LOGIC_NOT_MCU','status':'PASS','checks':[
    'portable devices','frozen snapshot remains consistent after live journal changes',
    'actual UART IRQ waits for physical TC and not stale TXE/TC flags',
    'fixed TX slot pool remains immutable through delayed TC; early-release negative control rejected',
    'paired COUNTFLAG clock: UART/ISR wrap ownership, snapshot races, zero/reload and PRIMASK restoration',
    'combined NVIC/PRIMASK masks, bootstrap gating, nested tokens and six IRQ injection windows; guard/gate negative controls',
    'byte SPI transport keeps CS, waits for real data and rejects incomplete/error transfers; matched control source',
    'timer setup preserves port priority settings and VAL; old override fails contract',
    'actual Ready-queue selection across 992 cache/list combinations; independent guard and fatal data',
    'real FreeRTOS POSIX product run survives injected zero, ghost and full cached bitmaps',
    'RDR drained before IRQ profiling, RX byte count, wrap, overruns and line notifications',
    'real FreeRTOS POSIX product sampling during long Flash operation',
    'mutex priority inheritance versus binary semaphore',
    'queue timeout/drop counters','high-priority starvation'],
    'mcu_timing_and_stack_claims':False}
(OUT/'result.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,ensure_ascii=False))
