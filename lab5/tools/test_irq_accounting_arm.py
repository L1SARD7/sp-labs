"""Real linked clock, IRQ accounting and mask code with modeled MMIO.

Nested exception order and SysTick values are controlled inputs. Instruction
and lock counts are observations, not Wokwi execution-time measurements.
"""
from pathlib import Path
import argparse
import hashlib
import json
import re
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE, UC_HOOK_MEM_READ, UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_SP

root = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--elf', type=Path)
p.add_argument('--output', type=Path)
args = p.parse_args()
path = args.elf or root / 'build/firmware.elf'
with path.open('rb') as stream:
    elf = ELFFile(stream)
    segments = [(s['p_vaddr'], s.data()) for s in elf.iter_segments() if s['p_type'] == 'PT_LOAD' and s['p_filesz']]
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}

class Target:
    def __init__(self):
        self.u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
        for base, size in ((0x08000000, 0x10000), (0x20000000, 0x4000), (0x50000000, 0x10000), (0xE000E000, 0x1000)):
            self.u.mem_map(base, size)
        for address, data in segments:
            self.u.mem_write(address, data)
        self.enabled = (1 << 28) | (1 << 27) | (1 << 7)
        self.ctrl = 0
        self.val = 47999
        self.locks = 0
        self.steps = 0
        self.output = bytearray()
        self.u.hook_add(UC_HOOK_MEM_READ, self.read)
        self.u.hook_add(UC_HOOK_MEM_WRITE, self.write)
        self.u.hook_add(UC_HOOK_CODE, self.instruction)
        self.u.mem_write(0xE000E014, struct.pack('<I', 47999))

    def put(self, name, value, size=4):
        self.u.mem_write(symbols[name], int(value).to_bytes(size, 'little'))

    def get(self, name, size=4):
        return int.from_bytes(self.u.mem_read(symbols[name], size), 'little')

    def read(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            u.mem_write(address, struct.pack('<I', self.enabled))
        elif address == 0xE000E010:
            u.mem_write(address, struct.pack('<I', self.ctrl))
            self.ctrl &= ~(1 << 16)
        elif address == 0xE000E018:
            u.mem_write(address, struct.pack('<I', self.val))

    def write(self, u, access, address, size, value, data):
        if address == 0xE000E100:
            self.enabled |= value
        elif address == 0xE000E180:
            self.enabled &= ~value

    def instruction(self, u, address, size, data):
        self.steps += 1
        if address == (symbols['rtos_lock'] & ~1):
            self.locks += 1
        if address == (symbols['board_emergency_write'] & ~1):
            ptr = u.reg_read(UC_ARM_REG_R0)
            raw = bytes(u.mem_read(ptr, 200)).split(b'\0', 1)[0]
            self.output.extend(raw)
            if self.output.endswith(b'END_FATAL\r\n'):
                u.emu_stop()
            else:
                u.reg_write(UC_ARM_REG_PC, u.reg_read(UC_ARM_REG_LR))

    def call(self, name, *arguments, fatal=False):
        for reg, arg in zip((UC_ARM_REG_R0, UC_ARM_REG_R1), arguments):
            self.u.reg_write(reg, arg)
        self.u.reg_write(UC_ARM_REG_SP, 0x20003000)
        self.u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
        self.u.emu_start(symbols[name] | 1, 0x0800fff0, count=100000)
        assert fatal or self.u.reg_read(UC_ARM_REG_PC) == 0x0800fff0, name

cases = []
observations = []
for current in (1, 0):
    t = Target()
    t.put('running', 1, 1)
    t.put('current', current)
    for name in ('whole_us', 'clock_last', 'switched_at'):
        t.put(name, 1000000, 8)
    t.val = 47951  # +1 us
    t.call('rtos_irq_enter')
    assert t.get('lr4_irq_depth') == 1 and t.get('irq_begin', 8) == 1000001
    assert t.get('idle_total', 8) == (1 if current == 0 else 0)
    t.val = 47279  # +15 us, nested entry must preserve the outer start.
    t.call('rtos_irq_enter')
    assert t.get('lr4_irq_depth') == 2 and t.get('irq_begin', 8) == 1000001
    t.call('rtos_irq_exit')
    assert t.get('lr4_irq_depth') == 1 and t.get('irq_total', 8) == 0
    t.val = 47039  # +20 us
    t.call('rtos_irq_exit')
    assert t.get('lr4_irq_depth') == 0 and t.get('irq_total', 8) == 19
    assert t.get('switched_at', 8) == 1000020 and t.get('lr4_mask_active') == 0
    assert t.enabled == ((1 << 28) | (1 << 27) | (1 << 7))
    label = 'nested_irq_from_idle' if current == 0 else 'nested_irq_from_task'
    cases.append(label)
    observations.append({'case': label, 'arm_instructions': t.steps, 'lock_calls': t.locks})

t = Target()
t.ctrl = 1 << 16
t.val = 0
t.call('SysTick_Handler')
assert t.get('uwTick') == 1 and t.get('whole_us', 8) == 1000
assert t.get('clock_last', 8) == 1000 and t.get('lr4_irq_depth') == 0
cases.append('boot_tick_advances_both_clocks_before_scheduler')

for number in (0, 25, 630, 0xff00, 0xffffffff):
    t = Target()
    t.u.mem_write(0x20003800, b'Test\0')
    t.call('bsp_fatal', 0x20003800, number, fatal=True)
    assert t.output == f'FATAL qp module=Test id={number}\r\nEND_FATAL\r\n'.encode()
cases.append('fatal_decimal_ids_keep_complete_end_marker')

result = {'result': 'PASS', 'domain': 'ACTUAL_ARM_CLOCK_AND_LOCKS_WITH_MODELED_MMIO_NOT_WOKWI',
          'build_id': sorted(set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}', path.read_bytes()))),
          'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(), 'cases': cases,
          'observations': observations, 'measured_wokwi_throughput': False}
destination = args.output or root / 'build/irq-accounting-arm-validation.json'
destination.write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
