"""Linked ARM division ABI against independent Python integer arithmetic.

Also runs the exact C 32-bit implementation natively against hardware divide.
No Wokwi timing or application PASS is inferred from these arithmetic tests.
"""
from pathlib import Path
import argparse
import hashlib
import json
import random
import struct
import subprocess
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS
from unicorn.arm_const import (UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3,
                              UC_ARM_REG_R4, UC_ARM_REG_R5, UC_ARM_REG_R6, UC_ARM_REG_R7,
                              UC_ARM_REG_R8, UC_ARM_REG_R9, UC_ARM_REG_R10, UC_ARM_REG_R11,
                              UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC)

root = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--elf', type=Path)
p.add_argument('--output', type=Path)
p.add_argument('--skip-native', action='store_true')
a = p.parse_args()
path = a.elf or root / 'build/firmware.elf'
u = Uc(UC_ARCH_ARM, UC_MODE_THUMB | UC_MODE_MCLASS)
regions = [(0x08000000, 0x10000), (0x20000000, 0x10000)]
for address, size in regions:
    u.mem_map(address, size)
with path.open('rb') as stream:
    elf = ELFFile(stream)
    for s in elf.iter_segments():
        if s['p_type'] == 'PT_LOAD' and s['p_filesz']:
            address, length = s['p_vaddr'], s['p_filesz']
            if not any(base <= address and address + length <= base + size for base, size in regions):
                base = address & ~4095
                size = ((address + length + 4095) & ~4095) - base
                u.mem_map(base, size)
                regions.append((base, size))
            u.mem_write(s['p_vaddr'], s.data())
    symbols = {s.name: s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
saved = (UC_ARM_REG_R4, UC_ARM_REG_R5, UC_ARM_REG_R6, UC_ARM_REG_R7,
         UC_ARM_REG_R8, UC_ARM_REG_R9, UC_ARM_REG_R10, UC_ARM_REG_R11)
regs = (UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3)

def call(name, args, pointer=None):
    for register, value in zip(regs, args):
        u.reg_write(register, value & 0xffffffff)
    for i, register in enumerate(saved):
        u.reg_write(register, 0x44550000 + i)
    u.mem_write(0x20008000, b'Z' * 24)
    u.mem_write(0x2000f000, struct.pack('<I', pointer or 0))
    u.reg_write(UC_ARM_REG_SP, 0x2000f000)
    u.reg_write(UC_ARM_REG_LR, 0x0800fff1)
    u.emu_start(symbols[name] | 1, 0x0800fff0, count=100000)
    assert u.reg_read(UC_ARM_REG_PC) == 0x0800fff0, name
    assert u.reg_read(UC_ARM_REG_SP) == 0x2000f000, name
    assert all(u.reg_read(register) == 0x44550000 + i for i, register in enumerate(saved)), name
    raw = bytes(u.mem_read(0x20008000, 24))
    assert raw[:8] == b'Z' * 8 and raw[16:] == b'Z' * 8
    return tuple(u.reg_read(register) for register in regs), raw[8:16]

rng = random.Random(316031)
v32 = [0, 1, 2, 3, 9, 10, 11, 19, 20, 31, 255, 65535, 65536,
       (1 << 31) - 1, 1 << 31, (1 << 32) - 2, (1 << 32) - 1]
p32 = {(n, d) for n in v32 for d in v32 if d}
p32.update((rng.getrandbits(32), 10 if i % 2 else (rng.getrandbits(32) or 1)) for i in range(8000))
aliases = [name for name in ('__aeabi_uidiv', '__udivsi3') if name in symbols]
assert aliases
for n, d in p32:
    q, r = divmod(n, d)
    result, _ = call('__aeabi_uidivmod', [n, d])
    assert result[:2] == (q, r), (n, d, result, q, r)
    for name in aliases:
        result, _ = call(name, [n, d])
        assert result[0] == q, (name, n, d, result)

v64 = v32 + [1 << 32, (1 << 32) + 1, (1 << 48) - 1,
              (1 << 63) - 1, 1 << 63, (1 << 64) - 2, (1 << 64) - 1]
p64 = {(n, d) for n in v64 for d in v64 if d}
p64.update((rng.getrandbits(rng.randrange(65)), rng.getrandbits(rng.randrange(1, 65)) or 1) for _ in range(8000))
for n, d in p64:
    q, r = divmod(n, d)
    args = [n, n >> 32, d, d >> 32]
    result, _ = call('__aeabi_uldivmod', args)
    assert result[0] | (result[1] << 32) == q, (n, d, result, q)
    assert result[2] | (result[3] << 32) == r, (n, d, result, r)
c_api_cases = [(0, 1), (1, 10), ((1 << 64) - 1, 3), ((1 << 64) - 1, 1 << 63)] if '__udivmoddi4' in symbols else []
for n, d in c_api_cases:
    result, raw = call('__udivmoddi4', [n, n >> 32, d, d >> 32], 0x20008008)
    assert result[0] | (result[1] << 32) == n // d and int.from_bytes(raw, 'little') == n % d
    result, raw = call('__udivmoddi4', [n, n >> 32, d, d >> 32])
    assert result[0] | (result[1] << 32) == n // d and raw == b'Z' * 8

# The linked weak EABI callback returns its input. Verify the adapter still
# passes zero/UINT64_MAX and returns a zero remainder without corrupting ABI.
zero_callback_cases = 0
for n in (0, 1, 1 << 63, (1 << 64) - 1):
    result, _ = call('__aeabi_uldivmod', [n, n >> 32, 0, 0])
    assert result[0] | (result[1] << 32) == ((1 << 64) - 1 if n else 0)
    assert result[2:] == (0, 0)
    zero_callback_cases += 1

native_pairs = 0
if not a.skip_native:
    out = root / 'build/division'
    out.mkdir(exist_ok=True)
    core = (root / 'firmware/BSP/div32.c').read_text().split('/* Quotient-only')[0]
    driver = out / 'native.c'
    driver.write_text(core + '''
#include <stdio.h>
uint32_t __aeabi_idiv0(uint32_t n){return n;}
int main(void){
 uint32_t n=0x316031,d=1;
 for(unsigned i=0;i<5000000U;++i){
  n=n*1664525U+1013904223U;d=d*1103515245U+12345U;
  uint32_t divisor=(i&1U)?10U:(d?d:1U);
  uint64_t result=__aeabi_uidivmod(n,divisor);
  if((uint32_t)result!=n/divisor || (uint32_t)(result>>32)!=n%divisor)return 1;
 }
 puts("NATIVE_DIVISION PASS pairs=5000000");return 0;
}
''')
    subprocess.run(['gcc', '-O2', str(driver), '-o', str(out / 'native')], check=True)
    result = subprocess.run([str(out / 'native')], capture_output=True, text=True, check=True)
    (out / 'native.log').write_text(result.stdout)
    native_pairs = 5000000
receipt = {'result': 'PASS', 'domain': 'LINKED_ARM_DIVISION_ABI_AND_INDEPENDENT_NATIVE_REFERENCE_NOT_WOKWI',
           'elf_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
           'unsigned32_pairs': len(p32), 'unsigned64_pairs': len(p64),
           'quotient_only_aliases': aliases, 'preserved_registers': 'r4-r11 and sp',
           'c_remainder_pointer_and_null': bool(c_api_cases),
           'c_api': 'LINKED_AND_CHECKED' if c_api_cases else 'UNUSED_ADAPTER_GC_NOT_LINKED',
           'native_pairs': native_pairs,
           'nonzero_divisors_only': False, 'zero_divisor_default_callback_cases': zero_callback_cases}
(a.output or root / 'build/division-arm-validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
print(json.dumps(receipt, indent=2))
