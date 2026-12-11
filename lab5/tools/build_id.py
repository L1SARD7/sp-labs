"""A source identity when the supplied ZIP is outside the student's Git repo."""
import hashlib
import argparse
from pathlib import Path

root = Path(__file__).resolve().parent.parent
parser=argparse.ArgumentParser()
parser.add_argument("--flags",default="")
args=parser.parse_args()
digest = hashlib.sha256()
digest.update(args.flags.encode()+b"\0")
for pattern in ("firmware/**/*.c", "firmware/**/*.h", "firmware/*.s", "firmware/*.ld",
                "firmware/Makefile", "chips/*.c", "chips/*.h", "chips/*.json", "diagram.json", "wokwi.toml"):
    for path in sorted(root.glob(pattern)):
        if "Drivers" in path.parts:
            continue
        digest.update(path.relative_to(root).as_posix().encode() + b"\0" + path.read_bytes())
if "-DLR5_RESET_GUARD=1" in args.flags.split():
    for name in ("reset.c", "reset.h", "reset.mk", "console.h"):
        path = root / "tests/powercut" / name
        digest.update(path.relative_to(root).as_posix().encode() + b"\0" + path.read_bytes())
if "-DLR5_TRACE_PINS" in args.flags.split():
    for name in ("prepare_bsp.py", "trace.mk"):
        path = root / "tests/trace" / name
        digest.update(path.relative_to(root).as_posix().encode() + b"\0" + path.read_bytes())
if "-DLR5_OOM_CONTEXT" in args.flags.split():
    for name in ("prepare_bsp.py", "compact.h", "probe.mk"):
        path = root / "tests/frequency-probe" / name
        digest.update(path.relative_to(root).as_posix().encode() + b"\0" + path.read_bytes())
print("src-" + digest.hexdigest()[:12])
