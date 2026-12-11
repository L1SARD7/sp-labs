"""Exercise the real SysTick wrapper, including delivery during a masked frame.

The counter/exception entry is a deterministic model, not Wokwi timing. Only
bsp_now and the upstream kernel tick body are sinks; the BSP gate executes ARM.
"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE, UC_HOOK_MEM_READ, UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_PC, UC_ARM_REG_LR, UC_ARM_REG_SP, UC_ARM_REG_PRIMASK, UC_ARM_REG_XPSR

p = argparse.ArgumentParser()
p.add_argument('--elf', type=Path)
p.add_argument('--tick-hz', type=int, default=1000)
a = p.parse_args()
r = Path(__file__).resolve().parents[1]
path = a.elf or r / 'build/firmware.elf'
with path.open('rb') as f:
    elf = ELFFile(f)
    segments = [(s['p_vaddr'], s.data()) for s in elf.iter_segments() if s['p_type'] == 'PT_LOAD' and s['p_filesz']]
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
depth_name = 'lr4_irq_depth' if 'lr4_irq_depth' in symbols else 'irq_depth'
step = 1000 // a.tick_hz

class Target:
    def __init__(self):
        self.u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
        for base, size in ((0x08000000, 0x10000), (0x20000000, 0x4000), (0x50000000, 0x10000), (0xE000E000, 0x1000)):
            self.u.mem_map(base, size)
        for address, data in segments:
            self.u.mem_write(address, data)
        self.now = 0
        self.calls = []
        self.ctrl = 0
        self.u.mem_write(0xE000E014, struct.pack('<I', 47999))
        self.u.mem_write(0xE000E018, struct.pack('<I', 47999))
        self.enabled = (1 << 28) | (1 << 27) | (1 << 7)
        self.u.hook_add(UC_HOOK_MEM_READ, self.read)
        self.u.hook_add(UC_HOOK_MEM_WRITE, self.write)
        for name in ('bsp_now', 'FreeRTOS_SysTick_Handler'):
            at = symbols[name] & ~1
            self.u.hook_add(UC_HOOK_CODE, self.sink, name, begin=at, end=at)
        self.put('lr4_port_nesting', 0)
        self.u.mem_write(symbols['running'], b'\1')

    def put(self, name, value):
        if name in symbols:
            self.u.mem_write(symbols[name], struct.pack('<I', value & 0xffffffff))

    def get(self, name):
        return struct.unpack('<I', self.u.mem_read(symbols[name], 4))[0]

    def read(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            u.mem_write(address, struct.pack('<I', self.enabled))
        elif address == 0xE000E010:
            u.mem_write(address, struct.pack('<I', self.ctrl))
            self.ctrl &= ~(1 << 16)

    def write(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            self.enabled |= value
        elif address == 0xE000E180:
            self.enabled &= ~value

    def sink(self, u, address, size, name):
        if name == 'bsp_now':
            u.reg_write(UC_ARM_REG_R0, self.now & 0xffffffff)
            u.reg_write(UC_ARM_REG_R1, self.now >> 32)
        else:
            self.calls.append((u.reg_read(UC_ARM_REG_PRIMASK), self.get('lr4_port_nesting'), self.get(depth_name)))
        u.reg_write(UC_ARM_REG_PC, u.reg_read(UC_ARM_REG_LR))

    def tick(self, ms, mask=0, nesting=0, prior_depth=0):
        self.now = ms * 1000
        self.ctrl = 1 << 16
        self.put('uwTick', ms - 1)
        self.put('lr4_port_nesting', nesting)
        self.put(depth_name, prior_depth)
        self.u.reg_write(UC_ARM_REG_PRIMASK, mask)
        self.u.reg_write(UC_ARM_REG_XPSR, 0x0100000f)
        self.u.reg_write(UC_ARM_REG_SP, 0x20003000)
        self.u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
        self.u.emu_start(symbols['SysTick_Handler'] | 1, 0x0800fff0, count=100000)
        assert self.get(depth_name) == prior_depth

    def lock(self, mask=0):
        self.u.reg_write(UC_ARM_REG_PRIMASK, mask)
        self.u.reg_write(UC_ARM_REG_XPSR, 0x01000000)
        self.u.reg_write(UC_ARM_REG_SP, 0x20003000)
        self.u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
        self.u.emu_start(symbols['rtos_lock'] | 1, 0x0800fff0, count=10000)
        return self.u.reg_read(UC_ARM_REG_R0)

    def unlock(self, token):
        self.u.reg_write(UC_ARM_REG_R0, token)
        self.u.reg_write(UC_ARM_REG_XPSR, 0x01000000)
        self.u.reg_write(UC_ARM_REG_SP, 0x20003000)
        self.u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
        self.u.emu_start(symbols['rtos_unlock'] | 1, 0x0800fff0, count=10000)

cases = []
for name, mask, nesting, depth in (
    ('held_bsp_mask', 1, 0, 0),
    ('kernel_critical_frame', 0, 1, 0),
    ('nested_uart_frame', 0, 0, 1),
):
    t = Target()
    token = t.lock() if name == 'held_bsp_mask' else None
    t.tick(step, mask, nesting, depth)
    assert not t.calls, (name, 'kernel entered protected context', t.calls)
    if token is not None:
        t.unlock(token)
    t.tick(2 * step)
    assert len(t.calls) == 2, (name, 'deferred elapsed tick was lost or double counted', t.calls)
    t.tick(2 * step)
    assert len(t.calls) == 2, (name, 'duplicate exception counted as elapsed time')
    cases.append(name)
    print(name, 'PASS')

t = Target()
token = t.lock()
t.tick(10 * step, mask=1)
t.unlock(token)
for ms, expected in ((11 * step, 4), (12 * step, 8), (13 * step, 12), (14 * step, 14)):
    before = len(t.calls)
    t.tick(ms)
    assert len(t.calls) == expected and len(t.calls) - before <= 4
cases.append('bounded_catch_up_without_double_count')
print(cases[-1], 'PASS')

t = Target()
outer = t.lock()
inner = t.lock(mask=1)
raw_uart = (1 << 27) if 'bsp_rx_gate' in symbols else 0
assert t.get('lr4_mask_active') == 1 and t.enabled == raw_uart
t.unlock(inner)
assert t.get('lr4_mask_active') == 1 and t.enabled == raw_uart
t.unlock(outer)
assert t.get('lr4_mask_active') == 0 and t.enabled == ((1 << 28) | (1 << 27) | (1 << 7))
cases.append('nested_lock_preserves_outer_gate')
print(cases[-1], 'PASS')

t = Target()
t.enabled = 0
token = t.lock(mask=1)
assert token != 0x80000000
t.unlock(token)
assert t.get('lr4_mask_active') == 0 and t.enabled == 0 and t.u.reg_read(UC_ARM_REG_PRIMASK) == 1
cases.append('outer_mask_with_empty_nvic_is_not_nested_token')
print(cases[-1], 'PASS')

t = Target()
t.put('kernel_tick_ms', 0xfffffffe)
t.tick((1 << 32) + 3)
t.tick((1 << 32) + 3)
expected = 5 // step
assert len(t.calls) == expected, ('millisecond wrap', len(t.calls), expected)
cases.append('millisecond_wrap')
assert all(mask == 0 and nesting == 0 and depth == 1 for mask, nesting, depth in t.calls)
print(cases[-1], 'PASS')
result = {'result': 'PASS', 'domain': 'ACTUAL_ARM_BSP_WITH_MODELED_EXCEPTION_DELIVERY_NOT_WOKWI',
          'tick_hz': a.tick_hz, 'cases': cases, 'kernel_tick_body': 'sink', 'exception_primask_enforcement': False}
image = path.read_bytes()
result['build_id'] = sorted(set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}', image)))
result['elf_sha256'] = hashlib.sha256(image).hexdigest()
(r / 'build' / ('kernel-tick-arm-validation.json' if a.tick_hz == 1000 else 'kernel-tick200-arm-validation.json')).write_text(json.dumps(result, indent=2) + '\n')
