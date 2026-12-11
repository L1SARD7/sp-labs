"""Rebuild the frozen controls; restore their config only while make needs it."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess

root = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--cross', default='arm-none-eabi-')
args = parser.parse_args()
records = {}
for role, name in [('lab3', 'lab3-control'), ('lab4', 'lab4-reference')]:
    base = root / 'baseline' / name
    firmware = base / 'build/firmware.bin'
    expected = hashlib.sha256(firmware.read_bytes()).hexdigest()
    config = base / 'wokwi.toml'
    template = (base / 'wokwi-reference.toml.in').read_bytes()
    created = not config.exists()
    if created:
        config.write_bytes(template)
    try:
        result = subprocess.run(['make', '-C', str(base / 'firmware'), '-j4',
                                 'CROSS_COMPILE=' + args.cross], capture_output=True, text=True)
        (base / 'build/rebuild.log').write_text(result.stdout + result.stderr)
        if result.returncode:
            raise RuntimeError(result.stderr[-3000:])
        actual = hashlib.sha256(firmware.read_bytes()).hexdigest()
        assert actual == expected, (role, 'frozen reference BIN changed', actual, expected)
        records[role] = {'result': 'PASS', 'bin_sha256': actual, 'byte_identical': True}
        print(role, 'reference BIN byte-identical', flush=True)
    finally:
        if created and config.read_bytes() == template:
            config.unlink()
(root / 'build/reference-rebuild.json').write_text(json.dumps(records, indent=2) + '\n')
