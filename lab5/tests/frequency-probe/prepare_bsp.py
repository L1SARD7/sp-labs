"""Append bounded failure-context counters only to the diagnostic image."""
from pathlib import Path
import sys
source, output = map(Path, sys.argv[1:])
text=source.read_text()
old='''    fatal_number((uint32_t)id);
    board_emergency_write("\\r\\nEND_FATAL\\r\\n");'''
new='''    fatal_number((uint32_t)id);
    board_emergency_write(" ao=");
    fatal_number(current);
    if (current) {
        board_emergency_write(" p1free=");
        fatal_number(QF_getPoolFree(1));
    }
    board_emergency_write("\\r\\nEND_FATAL\\r\\n");'''
assert text.count(old)==1,'Review the diagnostic fatal insertion after a source change'
output.parent.mkdir(parents=True,exist_ok=True)
output.write_text(text.replace(old,new))
