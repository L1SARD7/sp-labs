#!/usr/bin/env python3
"""Check allowed direct include dependencies between project layers."""
from pathlib import Path
import re
import sys

firmware = Path(__file__).resolve().parents[1] / "firmware"
layers = {
    "Contracts": ({"Contracts"}, {"stdbool.h", "stddef.h", "stdint.h"}),
    "Devices": ({"Devices", "Contracts"}, {"math.h", "string.h"}),
    "App": ({"App", "Devices", "Contracts"}, {"stdio.h", "string.h", "stdbool.h", "stddef.h", "stdint.h"}),
}
headers = {file.name: layer for layer in layers for file in (firmware / layer).glob("*.h")}
includes = re.compile(r"^\s*#\s*include\s*[<\"]([^>\"]+)[>\"]", re.MULTILINE)
violations = []
for layer, (allowed_layers, allowed_standard) in layers.items():
    for file in sorted((firmware / layer).iterdir()):
        if file.suffix not in {".c", ".h"}:
            continue
        for header in includes.findall(file.read_text(encoding="utf-8")):
            if header not in allowed_standard and headers.get(header) not in allowed_layers:
                violations.append(f"{file.relative_to(firmware)} includes {header}")
if violations:
    sys.exit("\n".join(violations))
print("Layer check: Contracts, Devices and App dependencies OK")
