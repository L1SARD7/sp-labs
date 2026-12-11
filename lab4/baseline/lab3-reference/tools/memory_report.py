#!/usr/bin/env python3
"""Record linked memory, RAM symbols and compiler stack frames."""
import argparse
import json
from pathlib import Path
import subprocess

root=Path(__file__).resolve().parent.parent
p=argparse.ArgumentParser(); p.add_argument("--prefix",default="arm-none-eabi-"); a=p.parse_args()
def run(tool,*args): return subprocess.check_output([a.prefix+tool,*map(str,args)],text=True,cwd=root)
elf=root/"build/firmware.elf"
sections={}
for line in run("size","-A",elf).splitlines():
    f=line.split()
    if len(f)==3 and f[0].startswith("."): sections[f[0]]=int(f[1])
symbols=[]
for line in run("nm","--size-sort","-S","--radix=d",elf).splitlines():
    f=line.split()
    if len(f)==4: symbols.append({"address":int(f[0]),"size":int(f[1]),"type":f[2],"name":f[3]})
frames=[]
linked_names={s["name"] for s in symbols}
for path in (root/"build").rglob("*.su"):
    for line in path.read_text().splitlines():
        f=line.split("\t")
        if len(f)>=3: frames.append({"location":f[0],"bytes":int(f[1]),"qualifier":f[2],"linked":f[0].rsplit(":",1)[-1] in linked_names})
data={"build_id":subprocess.check_output(["python3",root/"tools/build_id.py"],text=True).strip(),
      "compiler":run("gcc","--version").splitlines()[0],"sections":sections,
      "flash_capacity":32768,"ram_capacity":12288,"stack_reserved":3072,"heap_reserved":0,
      "ram_static_sections":sections[".data"]+sections[".bss"],
      "ram_layout_end_offset":4452,"ram_static_to_stack_gap":9216-4452,
      "top_ram_symbols":sorted([s for s in symbols if s["type"] in "bBdD"],key=lambda s:s["size"],reverse=True)[:12],
      "stack_frames":sorted(frames,key=lambda f:f["bytes"],reverse=True),
      "runtime_stack":"PENDING actual Wokwi MEM stack_used", "heap":"_sbrk always ENOMEM; count in MEM heap_attempts"}
for line in run("nm",elf).splitlines():
    f=line.split()
    if len(f)==3 and f[2]=="_ebss": data["ram_layout_end_offset"]=int(f[0],16)-0x20000000
data["ram_static_to_stack_gap"]=9216-data["ram_layout_end_offset"]
out=root/"docs/metrics"; out.mkdir(parents=True,exist_ok=True)
(out/"memory.json").write_text(json.dumps(data,indent=2),encoding="utf-8")
(out/"size.txt").write_text(run("size",elf)+"\n"+run("size","-A",elf),encoding="utf-8")
(out/"ram-symbols.txt").write_text("\n".join(f"{s['size']:5d} {s['name']}" for s in data["top_ram_symbols"])+"\n")
(out/"stack-frames.tsv").write_text("location\tbytes\tqualifier\tlinked\n"+"\n".join(f"{f['location']}\t{f['bytes']}\t{f['qualifier']}\t{f['linked']}" for f in data["stack_frames"])+"\n")
print(json.dumps({k:data[k] for k in ("build_id","ram_static_sections","ram_layout_end_offset","ram_static_to_stack_gap")},indent=2))
