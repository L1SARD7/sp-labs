"""CRC and bounded decimal formatting: host reference plus linked ARM.

zlib and Python decimal strings are independent references. Instruction
counts compare supplied images, not their Wokwi or hardware execution time.
"""
from pathlib import Path
import argparse
import ctypes
import hashlib
import json
import random
import struct
import subprocess
import zlib
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC

r = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--elf', type=Path)
p.add_argument('--output', type=Path)
p.add_argument('--arm-only', action='store_true')
a = p.parse_args()
path = a.elf or r / 'build/firmware.elf'
u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
u.mem_map(0x08000000, 0x10000)
u.mem_map(0x20000000, 0x10000)
with path.open('rb') as stream:
    e = ELFFile(stream)
    for segment in e.iter_segments():
        if segment['p_type'] == 'PT_LOAD' and segment['p_filesz']:
            u.mem_write(segment['p_vaddr'], segment.data())
    syms = {s.name: s['st_value'] for s in e.get_section_by_name('.symtab').iter_symbols()}
count = 0
def instruction(machine, address, size, data):
    global count
    count += 1

def call(name, *args, measure=False):
    global count
    count = 0
    for reg, value in zip((UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3), args):
        u.reg_write(reg, value)
    u.reg_write(UC_ARM_REG_SP, 0x2000f000)
    u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
    hook = u.hook_add(UC_HOOK_CODE, instruction) if measure else None
    if measure:
        u.ctl_remove_cache(0x08000000, 0x08010000)
    u.emu_start(syms[name] | 1, 0x0800fff0, count=2000000)
    if hook is not None:
        u.hook_del(hook)
    assert u.reg_read(UC_ARM_REG_PC) == 0x0800fff0, name
    return u.reg_read(UC_ARM_REG_R0), count

rng = random.Random(358)
data = bytes(rng.randrange(256) for _ in range(5000))
u.mem_write(0x20004000, data)
crc_cases = 0
crc_api = 'crc32_bytes' if 'crc32_bytes' in syms else 'crc32_update'
def crc_at(pointer, length, measure=False):
    if crc_api == 'crc32_bytes':
        return call(crc_api, pointer, length, measure=measure)
    value, steps = call(crc_api, 0xffffffff, pointer, length, measure=measure)
    return (~value & 0xffffffff), steps
for offset in range(4):
    for length in (0, 1, 20, 784):
        got, _ = crc_at(0x20004000 + offset, length)
        assert got == zlib.crc32(data[offset:offset + length])
        crc_cases += 1
_, crc_steps = crc_at(0x20004000, 784, measure=True)
stream_cases = 0
if 'crc32_update' in syms:
    for length in (0, 1, 31, 32, 33, 783, 784, 785, 4096):
        for part in (1, 7, 32, 64):
            crc = 0xffffffff
            for start in range(0, length, part):
                crc, _ = call('crc32_update', crc, 0x20004000 + start,
                              min(part, length - start))
            unchanged, _ = call('crc32_update', crc, 0x20004000, 0)
            assert unchanged == crc
            assert (~crc & 0xffffffff) == zlib.crc32(data[:length])
            stream_cases += 1
values = [0, 1, 9, 10, 99, 100, (1 << 31), (1 << 32) - 1,
          1 << 32, (1 << 32) + 1, 10**19, (1 << 64) - 1]
values += [rng.randrange(1 << bits) for bits in (32, 64) for _ in range(64)]
text_cases = 0
for prefix in (0, 175, 180, 190, 191):
    for value in values:
        u.mem_write(0x20008000, b'X' * prefix + b'\0' * (192 - prefix) + struct.pack('<I', prefix))
        call('text_u64', 0x20008000, 0, value & 0xffffffff, value >> 32)
        raw = bytes(u.mem_read(0x20008000, 196))
        expected = (b'X' * prefix + str(value).encode())[:191]
        assert raw[:192].split(b'\0', 1)[0] == expected, (prefix, value)
        assert struct.unpack('<I', raw[192:])[0] == len(expected)
        text_cases += 1
u.mem_write(0x20008000, b'\0' * 196)
_, text_steps = call('text_u64', 0x20008000, 0, 123456789, 0, measure=True)
host = None
if not a.arm_only:
    out = r / 'build/codec'
    out.mkdir(exist_ok=True)
    so = out / 'codec.so'
    subprocess.run(['gcc', '-O2', '-fPIC', '-shared', '-I' + str(r / 'firmware/App'),
                    str(r / 'firmware/App/journal.c'), str(r / 'firmware/App/text.c'), '-o', str(so)], check=True)
    lib = ctypes.CDLL(str(so))
    lib.crc32_bytes.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
    lib.crc32_bytes.restype = ctypes.c_uint32
    storage = ctypes.create_string_buffer(data)
    for length in range(4097):
        assert lib.crc32_bytes(storage, length) == zlib.crc32(data[:length])
    for _ in range(256):
        offset = rng.randrange(20)
        length = rng.randrange(4097)
        assert lib.crc32_bytes(ctypes.byref(storage, offset), length) == zlib.crc32(data[offset:offset + length])
    host = {'prefixes_including_empty': 4097, 'unaligned_ranges': 256}
result = {'result': 'PASS', 'domain': 'ACTUAL_ARM_CODEC_AND_NATIVE_C_ZLIB_REFERENCE_NOT_WOKWI',
          'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
          'arm_crc_cases': crc_cases, 'arm_streaming_crc_cases': stream_cases, 'crc_api': crc_api, 'arm_decimal_and_truncation_cases': text_cases,
          'instruction_counts': {'crc_784_bytes': crc_steps, 'decimal_123456789': text_steps},
          'host_crc': host}
(a.output or r / 'build/codec-arm-validation.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps(result, indent=2))
