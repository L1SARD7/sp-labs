"""Account actual linked ELF memory without adding task stacks to .bss twice."""
from pathlib import Path
import argparse,hashlib,json,re,subprocess
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--cross',default='arm-none-eabi-');args=p.parse_args()
def describe(directory):
    elf=directory/'firmware.elf'
    sections={}
    output=subprocess.check_output([args.cross+'objdump','-h',str(elf)],text=True)
    for line in output.splitlines():
        m=re.match(r'\s*\d+\s+(\S+)\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)',line)
        if m: sections[m[1]]={'bytes':int(m[2],16),'vma':int(m[3],16),'lma':int(m[4],16)}
    symbols={}
    nm=subprocess.check_output([args.cross+'nm','-S','--radix=d',str(elf)],text=True)
    for line in nm.splitlines():
        parts=line.split()
        if len(parts)==4:
            address,size,kind,name=parts
            if kind in 'bBdD':symbols[name]={'address':int(address),'bytes':int(size)}
    ram_end=max(s['vma']+s['bytes'] for s in sections.values() if 0x20000000<=s['vma']<0x20003000)
    stack_names=['fast_stack','sensor_stack','command_stack','storage_stack','tx_stack','idle_stack','sensor_backing']
    stack_data={n:sum(v['bytes'] for k,v in symbols.items() if k.split('.')[0]==n) for n in stack_names}
    image=(directory/'firmware.bin').read_bytes()
    result={'flash_image_bytes':len(image),'static_data_bytes':sections.get('.data',{}).get('bytes',0),
        'static_bss_bytes':sections.get('.bss',{}).get('bytes',0),
        'linker_ram_with_msp_reserve_bytes':ram_end-0x20000000,
        'ram_gap_bytes':12288-(ram_end-0x20000000),'task_stack_arrays_bytes':stack_data,
        'sha256_bin':hashlib.sha256(image).hexdigest(),'sections':sections,'ram_symbols':symbols}
    assert result['flash_image_bytes']<=32768 and result['linker_ram_with_msp_reserve_bytes']<=12288
    return result
results={name:describe(ROOT/rel) for name,rel in [('freertos','build'),('lab3-control','baseline/lab3-control/build'),('lab3-reference','baseline/lab3-reference/build')]}
for directory in (ROOT/'variants').iterdir():
    if (directory/'firmware.elf').exists(): results[directory.name]=describe(directory)
checks={}
for path in (ROOT/'firmware/Devices').glob('*.c'):
    ref=ROOT/'baseline/lab3-reference/firmware/Devices'/path.name
    checks[path.name]=path.read_bytes()==ref.read_bytes()
assert all(checks.values())
document={'domain':'ELF_STATIC_BUILD','builds':results,'unchanged_device_drivers':checks,
    'notes':['Task stacks, TCB pools and queues are already inside static .bss; only MSP reserve is additional.',
             'GNU size bss may include ._user_heap_stack. Use the explicit section breakdown.',
             'LTO merges kernel objects into ltrans. Exact per-object kernel Flash attribution is not claimed; keep the final map and symbols.',
             'Runtime stack use, task CPU and STM32 timing require actual Wokwi logs; static reservations are not high-water measurements.']}
(ROOT/'build/memory.json').write_text(json.dumps(document,indent=2)+'\n')
print(json.dumps({k:{n:v[n] for n in ['flash_image_bytes','static_data_bytes','static_bss_bytes','linker_ram_with_msp_reserve_bytes','ram_gap_bytes']} for k,v in results.items()},indent=2))
