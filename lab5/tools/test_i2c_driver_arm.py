"""Production I2C C source compiled for ARM, with modeled GPIO/SysTick.

Checks wire bits, byte order, bounded grouping and WAIT/error resumption.
The model supplies slave ACK/data; it does not model Wokwi instruction timing.
"""
from pathlib import Path
import argparse
import hashlib
import json
import struct
import subprocess
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_MEM_READ, UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC

root = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--cross', default='arm-none-eabi-')
p.add_argument('--source', type=Path)
p.add_argument('--output', type=Path)
a = p.parse_args()
source = a.source or root / 'firmware/BSP/io.c'
out = root / 'build/i2c-driver'
out.mkdir(exist_ok=True)
stub = out / 'clock.c'
stub.write_text('#include <stdint.h>\nuint32_t test_ms;\nuint32_t bsp_ms(void){return test_ms;}\n')
script = out / 'probe.ld'
script.write_text('ENTRY(bsp_i2c_begin)\nSECTIONS{.text 0x100000 : {*(.text*) *(.rodata*)}\n.ARM : {*(.ARM.exidx*)}\n.data 0x20000000 : {*(.data*)}\n.bss : {*(.bss*) *(COMMON)}}\n')
fw = root / 'firmware'
inc = ['BSP', 'App', 'Devices', 'Contracts', 'Platform', 'Core/Inc',
       'Drivers/STM32C0xx_HAL_Driver/Inc', 'Drivers/STM32C0xx_HAL_Driver/Inc/Legacy',
       'Drivers/CMSIS/Device/ST/STM32C0xx/Include', 'Drivers/CMSIS/Include']
image = out / 'probe.elf'
cmd = [a.cross + 'gcc', '-mcpu=cortex-m0plus', '-mthumb', '-std=c11', '-Oz', '-g',
       '-ffunction-sections', '-fdata-sections', '-DSTM32C031xx', '-DUSE_HAL_DRIVER']
cmd += ['-I' + str(fw / n) for n in inc]
cmd += [str(source), str(stub), '-nostartfiles', '--specs=nano.specs', '--specs=nosys.specs',
        '-Wl,--gc-sections,--undefined=bsp_i2c_step,--undefined=bsp_i2c_release',
        '-T' + str(script), '-o', str(image)]
subprocess.run(cmd, check=True, capture_output=True)
with image.open('rb') as stream:
    elf = ELFFile(stream)
    segments = [(s['p_vaddr'], s.data()) for s in elf.iter_segments() if s['p_type'] == 'PT_LOAD' and s['p_filesz']]
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
    layout = {}
    for cu in elf.get_dwarf_info().iter_CUs():
        for die in cu.iter_DIEs():
            if die.attributes.get('DW_AT_name') and die.attributes['DW_AT_name'].value == b'BspI2c':
                record = die.get_DIE_from_attribute('DW_AT_type')
                for member in record.iter_children():
                    name = member.attributes['DW_AT_name'].value.decode()
                    layout[name] = member.attributes['DW_AT_data_member_location'].value
                break
    assert layout['index'] == 49 and layout['bit'] == 50 and layout['phase'] == 51
    assert layout['data'] == 53 and layout['used'] == 59
STATE, GPIO = 0x20001000, 0x50000400
MORE, DONE, WAIT = 0, 1, 2

class Target:
    def __init__(self, op=1):
        self.u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
        for base, size in ((0x100000, 0x40000), (0x20000000, 0x20000),
                           (0x50000000, 0x10000), (0xE000E000, 0x1000)):
            self.u.mem_map(base, size)
        for address, data in segments:
            self.u.mem_write(address, data)
        self.moder = 0
        self.counter = 47999
        self.data = bytes([0x68]) if op == 0 else bytes([0x12, 0x34, 0xfe, 0xdc, 0x20, 0])
        self.wire = []
        self.nack = None
        self.stretch = False
        self.stuck = False
        self.u.hook_add(UC_HOOK_MEM_READ, self.read)
        self.u.hook_add(UC_HOOK_MEM_WRITE, self.write)
        self.u.mem_write(0xE000E014, struct.pack('<I', 47999))
        self.call('bsp_i2c_begin', STATE, op)

    def byte(self, offset):
        return self.u.mem_read(STATE + offset, 1)[0]

    def state(self):
        return self.byte(49), self.byte(50), self.byte(51)

    def status(self):
        return self.byte(layout['status'])

    def sda(self):
        index, bit, _ = self.state()
        op = self.byte(index) if index < self.byte(48) else 0
        master = ((self.moder >> 18) & 3) == 0
        if self.stuck:
            return 0
        if op == 2 and bit == 8:
            return int(index == self.nack)
        if op in (3, 4) and bit < 8:
            return (self.data[self.byte(59)] >> (7 - bit)) & 1
        return int(master)

    def read(self, u, access, address, size, value, data):
        if address == 0xE000E018:
            u.mem_write(address, struct.pack('<I', self.counter))
            self.counter = (self.counter - 400) % 48000
        elif address == GPIO + 16:
            index, bit, _ = self.state()
            scl = ((self.moder >> 16) & 3) == 0
            if self.stretch and index == 1 and bit == 3:
                scl = False
            u.mem_write(address, struct.pack('<I', (int(scl) << 8) | (self.sda() << 9)))

    def write(self, u, access, address, size, value, data):
        if address != GPIO:
            return
        was_scl = ((self.moder >> 16) & 3) == 0
        self.moder = value
        scl = ((value >> 16) & 3) == 0
        index = self.byte(49)
        op = self.byte(index) if index < self.byte(48) else 0
        if scl and not was_scl and op in (2, 3, 4):
            self.wire.append((index, op, self.sda()))

    def call(self, name, *args):
        for reg, value in zip((UC_ARM_REG_R0, UC_ARM_REG_R1), args):
            self.u.reg_write(reg, value)
        self.u.reg_write(UC_ARM_REG_SP, 0x2001fff0)
        self.u.reg_write(UC_ARM_REG_LR, 0x128001)
        self.u.emu_start(symbols[name] | 1, 0x128000, count=500000)
        assert self.u.reg_read(UC_ARM_REG_PC) == 0x128000
        return self.u.reg_read(UC_ARM_REG_R0)

    def finish(self):
        groups = []
        for _ in range(100):
            before = self.byte(49)
            result = self.call('bsp_i2c_step', STATE)
            groups.append(self.byte(49) - before)
            assert groups[-1] <= 4
            if result == DONE:
                return groups
            assert result == MORE
        raise AssertionError('No I2C completion')

cases, observed = [], []
for op in (0, 1):
    t = Target(op)
    groups = t.finish()
    assert t.status() == 0 and t.byte(59) == len(t.data)
    assert bytes(t.u.mem_read(STATE + 53, len(t.data))) == t.data
    index = 0
    for entry in range(t.byte(48)):
        kind = t.byte(entry)
        if kind not in (2, 3, 4):
            continue
        bits = [v for at, _, v in t.wire if at == entry]
        assert len(bits) == 9, (op, entry, bits)
        byte = sum(v << (7 - n) for n, v in enumerate(bits[:8]))
        if kind == 2:
            assert byte == t.byte(24 + entry) and bits[8] == 0
        else:
            assert byte == t.data[index] and bits[8] == int(kind == 4)
            index += 1
    observed.append({'request': 'init' if op == 0 else 'accel', 'operations_per_step': groups,
                     'wire_sha256': hashlib.sha256(bytes(v for _, _, v in t.wire)).hexdigest()})
    cases.append('init_wire' if op == 0 else 'accel_wire')

t = Target()
t.nack = 1
t.finish()
assert t.status() == 1
assert (t.moder & ((3 << 16) | (3 << 18))) == 0
cases.append('nack_stops_and_releases_lines')
t = Target()
t.stuck = True
assert t.call('bsp_i2c_step', STATE) == DONE and t.status() == 3
cases.append('sda_bus_fault')
for timeout in (False, True):
    t = Target()
    t.stretch = True
    for _ in range(5):
        status = t.call('bsp_i2c_step', STATE)
        if status == WAIT:
            break
        assert status == MORE
    assert status == WAIT
    assert t.state() == (1, 3, 1)
    t.u.mem_write(symbols['test_ms'], struct.pack('<I', 3 if timeout else 1))
    if timeout:
        assert t.call('bsp_i2c_step', STATE) == DONE and t.status() == 2
        cases.append('clock_stretch_timeout')
    else:
        t.stretch = False
        t.finish()
        assert t.status() == 0 and bytes(t.u.mem_read(STATE + 53, 6)) == t.data
        cases.append('clock_stretch_resumes_mid_byte')
result = {'result': 'PASS', 'domain': 'ARM_COMPILED_PRODUCTION_IO_SOURCE_MODELED_GPIO_NOT_WOKWI',
          'source_sha256': hashlib.sha256(source.read_bytes()).hexdigest(),
          'probe_elf_sha256': hashlib.sha256(image.read_bytes()).hexdigest(), 'cases': cases,
          'transactions': observed, 'slave_ack_and_data': 'modeled', 'wokwi_timing': 'NOT_MEASURED'}
(a.output or root / 'build/i2c-driver-arm-validation.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
