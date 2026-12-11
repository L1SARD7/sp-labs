"""Real linked microsecond/HAL readers with delayed exception delivery.

Each wrap is sampled by a higher-priority IRQ before the delayed SysTick
exception runs. This is a counter-state model, not a Wokwi time measurement.
"""
from arm_uart_model import *
import hashlib

def put(t,name,n,size=4):t.u.mem_write(symbols[name],int(n).to_bytes(size,'little'))
def get(t,name,size=4):return int.from_bytes(t.u.mem_read(symbols[name],size),'little')
def target(ms=0):
 t=Target();t.real_locks=t.real_irq=t.real_clock=True;t.external_tick=False
 t.now=ms*1000
 put(t,'running',0,1);put(t,'uwTick',ms&0xffffffff)
 for n in ('whole_us','clock_last','switched_at'):put(t,n,t.now,8)
 return t

t=target()
for ms in range(1,25):
 t.now=ms*1000+10;t.ctrl=1<<16;t.call('bsp_now')
 assert t.call('bsp_ms')==ms,('sampled wrap not reflected in HAL',ms,t.call('bsp_ms'))
 assert get(t,'whole_us',8)==ms*1000
cases=['twenty_four_sampled_wraps_advance_hal_without_systick_exception']
t.call('SysTick_Handler')
assert t.call('bsp_ms')==24 and get(t,'whole_us',8)==24000
cases.append('delayed_systick_after_consumed_flag_does_not_double_increment')
t.now=25010;t.ctrl=1<<16;t.call('SysTick_Handler')
assert t.call('bsp_ms')==25 and get(t,'whole_us',8)==25000
for _ in range(3):t.call('bsp_now')
assert t.call('bsp_ms')==25
cases.append('ordinary_systick_and_repeated_reads_count_one_wrap')
t=target((1<<32)-2)
for index,expected in enumerate((0xffffffff,0,1),1):
 t.now=(((1<<32)-2)+index)*1000+10;t.ctrl=1<<16;t.call('bsp_now')
 assert t.call('bsp_ms')==expected
 assert get(t,'whole_us',8)==(((1<<32)-2)+index)*1000
cases.append('hal_32bit_wrap_preserves_64bit_microseconds')
path=args.elf or root/'build/firmware.elf'
receipt={'result':'PASS','domain':'ACTUAL_ARM_COUNTFLAG_AND_HAL_WITH_MODELED_MMIO_NOT_WOKWI',
 'elf_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'cases':cases,
 'counter_limit':'COUNTFLAG retains one pending wrap; assumes at least one clock observation per hardware period. Multiple wholly unobserved wraps cannot be reconstructed.'}
(root/'build/hal-clock-arm-validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt,indent=2))
