"""Decode mode-0 NOR traffic and reconstruct observed bank contents.

The reconstructed state assumes the same custom-chip instance persists.
Readback mismatches expose a broken assumption; this is not proof about
storage after the capture ends or after a new simulator session starts.
"""
from pathlib import Path
from bisect import bisect_right
import argparse
import collections
import hashlib
import json
import struct
import zlib
from decode_lr5_uart_vcd import read_vcd

p = argparse.ArgumentParser()
p.add_argument('input', type=Path)
p.add_argument('--output-dir', type=Path, required=True)
a = p.parse_args()
names, values, end = read_vcd(a.input)
signals = {name: values[key] for key, name in names.items()}
required = ['FLASH_CS', 'FLASH_SCK', 'FLASH_MOSI', 'FLASH_MISO']
assert all(n in signals for n in required), 'SPI-labelled diagram required'
times = {n: [t for t, v in signals[n]] for n in required}
def level(name, t):
    index = bisect_right(times[name], t) - 1
    return signals[name][index][1] if index >= 0 else 0

transactions = []
cs = signals['FLASH_CS']
for index, (start, high) in enumerate(cs[:-1]):
    if high:
        continue
    stop = cs[index + 1][0]
    clocks = signals['FLASH_SCK'][bisect_right(times['FLASH_SCK'], start):bisect_right(times['FLASH_SCK'], stop)]
    rises = [t for t, value in clocks if value]
    if not rises:
        continue
    out, incoming = [], []
    for first in range(0, len(rises) // 8 * 8, 8):
        out.append(sum(level('FLASH_MOSI', rises[first + bit]) << (7 - bit) for bit in range(8)))
        incoming.append(sum(level('FLASH_MISO', rises[first + bit]) << (7 - bit) for bit in range(8)))
    opcode = out[0] if out else None
    address = int.from_bytes(bytes(out[1:4]), 'big') if opcode in (2, 3, 32) and len(out) >= 4 else None
    transactions.append({'start_ns': start, 'end_ns': stop, 'opcode': opcode,
                         'address': address, 'mosi': bytes(out).hex(), 'miso': bytes(incoming).hex(),
                         'bits': len(rises), 'complete_bytes': len(rises) % 8 == 0})

base = 0x7FD000
memory = bytearray(b'\xFF' * 0x3000)
wel, busy_until = False, 0
mismatches, writes = [], []
for t in transactions:
    opcode, address = t['opcode'], t['address']
    out, incoming = bytes.fromhex(t['mosi']), bytes.fromhex(t['miso'])
    if opcode == 3 and address is not None:
        for i, value in enumerate(incoming[4:]):
            target = address + i
            if base <= target < base + len(memory) and memory[target - base] != value:
                mismatches.append({'at_ns': t['start_ns'], 'address': target,
                                   'wire_value': value, 'reconstructed_value': memory[target - base]})
    # The custom-chip's select callback applies writes at CS HIGH.
    if t['end_ns'] < busy_until:
        continue
    if opcode == 6 and len(out) == 1:
        wel = True
    elif opcode == 32 and wel and len(out) == 4:
        sector = address & ~4095
        for target in range(sector, sector + 4096):
            if base <= target < base + len(memory):
                memory[target - base] = 255
        wel = False
        busy_until = t['end_ns'] + 120000000
        writes.append({'kind': 'ERASE', 'address': sector, 'bytes': 4096, 'at_ns': t['end_ns']})
    elif opcode == 2 and wel and len(out) > 4:
        for i, value in enumerate(out[4:260]):
            target = (address & ~255) | ((address + i) & 255)
            if base <= target < base + len(memory):
                memory[target - base] &= value
        wel = False
        busy_until = t['end_ns'] + 1000000
        writes.append({'kind': 'PROGRAM', 'address': address, 'bytes': len(out) - 4, 'at_ns': t['end_ns']})

banks = []
for n in range(2):
    data = bytes(memory[n * 4096:n * 4096 + 792])
    magic, generation, count, sequence = struct.unpack('<4I', data[:16])
    stored = int.from_bytes(data[784:788], 'little')
    calculated = zlib.crc32(data[:784])
    commit = int.from_bytes(data[788:792], 'little')
    banks.append({'bank': n, 'address': base + n * 4096, 'magic': magic,
                  'generation': generation, 'records': count, 'sequence': sequence,
                  'crc_stored': stored, 'crc_calculated': calculated, 'commit': commit,
                  'valid_header_crc_commit': magic == 0x33474F4C and count <= 32 and stored == calculated and commit == 0xA53CC35A,
                  'snapshot_hex': data.hex()})
result = {'domain': 'ACTUAL_VCD_SPI_BYTES_WITH_RECONSTRUCTED_NOR_STATE',
          'source_name': a.input.name, 'source_sha256': hashlib.sha256(a.input.read_bytes()).hexdigest(),
          'capture_end_ns': end, 'transaction_count': len(transactions),
          'opcode_counts': dict(collections.Counter(f'0x{t["opcode"]:02x}' for t in transactions if t['opcode'] is not None)),
          'transactions': transactions, 'applied_write_commands': writes,
          'reconstructed_banks': banks, 'readback_mismatches': mismatches,
          'limits': ['No claim about NOR after capture end or a new simulator session.',
                     'Bank validity includes header, whole-image CRC and commit; per-record CRC is not rechecked by this decoder.']}
a.output_dir.mkdir(parents=True, exist_ok=True)
(a.output_dir / 'spi.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({'transactions': len(transactions), 'readback_mismatches': len(mismatches),
                  'banks': [{k: v for k, v in d.items() if k != 'snapshot_hex'} for d in banks]}, indent=2))
