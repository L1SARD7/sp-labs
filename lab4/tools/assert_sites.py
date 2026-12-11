"""Resolve generic assertion return PCs against the exact target ELF."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess


def build_sites(elf, cross, build_id, output):
    elf = Path(elf)
    disassembly = subprocess.check_output([cross + 'objdump', '-d', str(elf)], text=True)
    sites = {}
    for line in disassembly.splitlines():
        match = re.match(r'^\s*([0-9a-f]+):\s+[0-9a-f]{4}\s+[0-9a-f]{4}\s+bl\s+.*<rtos_assert>', line)
        if not match:
            continue
        call = int(match[1], 16)
        symbol, source = subprocess.check_output(
            [cross + 'addr2line', '-f', '-C', '-e', str(elf), hex(call)], text=True).splitlines()
        sites[str((call + 4) | 1)] = {
            'call_address': call, 'return_address': (call + 4) | 1,
            'symbol': symbol, 'source': source,
        }
    if not sites:
        raise ValueError('No generic assertion call sites in target ELF')
    result = {'build_id': build_id, 'elf_sha256': hashlib.sha256(elf.read_bytes()).hexdigest(),
              'domain': 'STATIC_ELF_CALL_SITES_NOT_RUNTIME', 'sites': sites}
    Path(output).write_text(json.dumps(result, indent=2) + '\n')
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--elf', required=True)
    parser.add_argument('--cross', default='arm-none-eabi-')
    parser.add_argument('--build-id', required=True)
    parser.add_argument('--out', required=True)
    args = parser.parse_args()
    result = build_sites(args.elf, args.cross, args.build_id, args.out)
    print(json.dumps({'build': result['build_id'], 'assert_sites': len(result['sites'])}))
