"""Apply the trace-only GPIO fix without changing the frozen product source."""
from pathlib import Path
import sys

source, output = map(Path, sys.argv[1:])
text = source.read_text()
old = '''    pins |= ((GPIO_PIN_2 | GPIO_PIN_6 | GPIO_PIN_7) << 16) |
            ((current & 1U) << 2) | ((current & 6U) << 5);'''
new = '''    uint32_t id_bits = ((current & 1U) << 2) | ((current & 6U) << 5);
    pins |= id_bits | (((GPIO_PIN_2 | GPIO_PIN_6 | GPIO_PIN_7) ^ id_bits) << 16);'''
assert text.count(old) == 1, 'Trace source changed; review the isolated replacement'
output.parent.mkdir(parents=True, exist_ok=True)
output.write_text(text.replace(old, new))
