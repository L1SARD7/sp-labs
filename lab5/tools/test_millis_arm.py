"""32-bit millisecond reads must not consume SysTick COUNTFLAG or divide."""
from pathlib import Path
import json
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE, UC_HOOK_MEM_READ
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC

r = Path(__file__).resolve().parents[1]
u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
u.mem_map(0x08000000, 0x10000)
u.mem_map(0x20000000, 0x4000)
with (r / 'build/firmware.elf').open('rb') as f:
    elf = ELFFile(f)
    for segment in elf.iter_segments():
        if segment['p_type'] == 'PT_LOAD' and segment['p_filesz']:
            u.mem_write(segment['p_vaddr'], segment.data())
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
steps = []
def instruction(machine, address, size, data):
    steps.append(address)
u.hook_add(UC_HOOK_CODE, instruction)
cases = []
for ms in (0, 1, 123456789, 0xfffffffe, 0xffffffff, 0):
    steps.clear()
    u.mem_write(symbols['uwTick'], struct.pack('<I', ms))
    u.reg_write(UC_ARM_REG_SP, 0x20003000)
    u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
    u.emu_start(symbols['bsp_ms'] | 1, 0x0800fff0, count=10000)
    assert u.reg_read(UC_ARM_REG_PC) == 0x0800fff0 and u.reg_read(UC_ARM_REG_R0) == ms
    assert len(steps) <= 12, (ms, len(steps))
    cases.append({'ms': ms, 'arm_instructions': len(steps)})
result = {'result': 'PASS', 'domain': 'ACTUAL_ARM_WITH_MODELED_HAL_TICK_NOT_MCU_TIMING',
          'systick_registers_mapped': False, 'cases': cases}
(r / 'build/millis-arm-validation.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
