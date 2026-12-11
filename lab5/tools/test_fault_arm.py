"""Run the actual ARM fault trampoline/report with a captured UART sink.

Checks MSP/PSP frame selection and an invalid frame. This is not a peripheral
or Wokwi timing model; only the polled UART sink is intercepted.
"""
from pathlib import Path
import json
import struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_MCLASS, UC_MODE_THUMB, UC_HOOK_CODE
from unicorn.arm_const import (
    UC_ARM_REG_R0, UC_ARM_REG_LR, UC_ARM_REG_PC, UC_ARM_REG_MSP,
    UC_ARM_REG_PSP, UC_ARM_REG_CONTROL, UC_ARM_REG_XPSR, UC_ARM_REG_PRIMASK,
)

root = Path(__file__).resolve().parents[1]
with (root / 'build/firmware.elf').open('rb') as stream:
    elf = ELFFile(stream)
    segments = [(p['p_vaddr'], p.data()) for p in elf.iter_segments()
                if p['p_type'] == 'PT_LOAD' and p['p_filesz']]
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
assert struct.unpack('<I', (root / 'build/firmware.bin').read_bytes()[12:16])[0] == symbols['HardFault_Handler'] | 1

cases = []
for kind, frame, exception_return in [
    ('psp', 0x20001000, 0xFFFFFFFD),
    ('msp', 0x20002F00, 0xFFFFFFF9),
    ('invalid-frame', 0x12340, 0xFFFFFFFD),
]:
    uc = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
    uc.mem_map(0x08000000, 0x10000)
    uc.mem_map(0x20000000, 0x4000)
    uc.mem_map(0xE000E000, 0x1000)
    for address, data in segments:
        uc.mem_write(address, data)
    pc, lr = (0, 0) if kind == 'invalid-frame' else (0x08001234, 0x08005679)
    if kind != 'invalid-frame':
        uc.mem_write(frame, struct.pack('<8I', 1, 2, 3, 4, 12, lr, pc, 0x01000000))
    uc.reg_write(UC_ARM_REG_MSP, frame if kind == 'msp' else 0x20002D80)
    uc.reg_write(UC_ARM_REG_PSP, frame)
    uc.reg_write(UC_ARM_REG_CONTROL, 2)
    uc.reg_write(UC_ARM_REG_XPSR, 0x01000003)
    uc.reg_write(UC_ARM_REG_LR, exception_return)
    chunks = []

    def uart(machine, address, size, user_data):
        pointer = machine.reg_read(UC_ARM_REG_R0)
        data = bytes(machine.mem_read(pointer, 256)).split(b'\0', 1)[0]
        chunks.append(data.decode('ascii'))
        if 'END_FATAL' in ''.join(chunks):
            machine.emu_stop()
        else:
            machine.reg_write(UC_ARM_REG_PC, machine.reg_read(UC_ARM_REG_LR))

    sink = symbols['board_emergency_write'] & ~1
    uc.hook_add(UC_HOOK_CODE, uart, begin=sink, end=sink)
    uc.emu_start(symbols['HardFault_Handler'] | 1, 0, count=100000)
    output = ''.join(chunks)
    assert f'pc=0x{pc:08x}' in output, (kind, output)
    assert f'lr=0x{lr:08x}' in output and f'frame=0x{frame:08x}' in output
    assert f'exc_return=0x{exception_return:08x}' in output and 'END_FATAL' in output
    assert uc.reg_read(UC_ARM_REG_PRIMASK) == 1
    assert 0x20002F00 <= uc.reg_read(UC_ARM_REG_MSP) <= 0x20003000
    print(kind, 'PASS')
    cases.append({'case': kind, 'result': 'PASS', 'report': output})

(root / 'build/fault-arm-validation.json').write_text(json.dumps({
    'result': 'PASS', 'domain': 'ARM_INSTRUCTION_EMULATION_NOT_MCU_TIMING',
    'uart_sink': 'intercepted', 'cases': cases,
}, indent=2) + '\n')
