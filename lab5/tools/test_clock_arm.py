"""Actual ARM SysTick reader under deterministic counter/rollover inputs."""
from pathlib import Path
import json
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_SP

r = Path(__file__).resolve().parents[1]
u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
for base, size in ((0x08000000, 0x10000), (0x20000000, 0x4000), (0xE000E000, 0x1000)):
    u.mem_map(base, size)
with (r / 'build/firmware.elf').open('rb') as stream:
    elf = ELFFile(stream)
    for segment in elf.iter_segments():
        if segment['p_type'] == 'PT_LOAD' and segment['p_filesz']:
            u.mem_write(segment['p_vaddr'], segment.data())
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}

def stub(machine, address, size, name):
    if name == 'rtos_lock':
        machine.reg_write(UC_ARM_REG_R0, 0)
    machine.reg_write(UC_ARM_REG_PC, machine.reg_read(UC_ARM_REG_LR))

for name in ('rtos_lock', 'rtos_unlock'):
    at = symbols[name] & ~1
    u.hook_add(UC_HOOK_CODE, stub, name, begin=at, end=at)
u.mem_write(0xE000E014, struct.pack('<I', 47999))
values = []
for val, flag, expected in ((47951, 0, 1), (0, 1, 1000), (47903, 0, 1002),
                            (47951, 0, 1002), (0, 1, 2000), (47999, 0, 2000),
                            (47951, 0, 2001)):
    u.mem_write(0xE000E010, struct.pack('<I', flag << 16))
    u.mem_write(0xE000E018, struct.pack('<I', val))
    u.reg_write(UC_ARM_REG_SP, 0x20003000)
    u.reg_write(UC_ARM_REG_LR, 0x0800FFF1)
    u.emu_start(symbols['bsp_now'] | 1, 0x0800FFF0, count=10000)
    actual = u.reg_read(UC_ARM_REG_R0) | (u.reg_read(UC_ARM_REG_R1) << 32)
    assert actual == expected, (val, flag, actual, expected)
    values.append(actual)
assert values == sorted(values)
assert struct.unpack('<I', u.mem_read(symbols['clock_backsteps'], 4))[0] == 1
result = {'result': 'PASS', 'domain': 'ARM_INSTRUCTIONS_WITH_MODELED_SYSTICK_NOT_WOKWI_TIMING',
          'values_us': values, 'backward_candidates_detected': 1}
(r / 'build/clock-arm-validation.json').write_text(json.dumps(result, indent=2) + '\n')
print(result)
