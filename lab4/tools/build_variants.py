"""Build the ready-to-run STM32 variants with the real 32K/12K linker limits."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
from assert_sites import build_sites

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--cross',default=os.environ.get('CROSS_COMPILE','arm-none-eabi-'))
args=parser.parse_args()
variants={
 'normal':('',False),
 'tick100':('-DLR4_TICK_HZ=100',False),
 'os-tests':('-DLR4_DIAGNOSTICS -DLR4_DIAG_ONLY',False),
 'stack-fault':('-DLR4_DIAGNOSTICS -DLR4_DIAG_ONLY -DLR4_STACK_FAULT',False),
 'stack-unchecked':('-DLR4_DIAGNOSTICS -DLR4_DIAG_ONLY -DLR4_STACK_FAULT -DLR4_OVERFLOW_CHECK=0',False),
 'heap-fault':('-DLR4_DIAGNOSTICS -DLR4_DIAG_ONLY -DLR4_HEAP_BYTES=64 -DLR4_HEAP_FAULT',True),
}
previous=json.loads((ROOT/'build/variants.json').read_text()) if (ROOT/'build/variants.json').exists() else {}
standalone={name:entry for name,entry in previous.get('variants',{}).items() if entry.get('kernel')=='NONE'}
manifest={'board':'NUCLEO-C031C6','cpu_hz':48000000,'flash_limit':32768,'ram_limit':12288,
 'kernel':'FreeRTOS-Kernel V11.1.0','port':'GCC/ARM_CM0','measurements':'build outputs only; Wokwi test results pending','variants':{}}
for name,(flags,heap) in variants.items():
    directory=ROOT/('build' if name=='normal' else 'variants/'+name)
    directory.mkdir(parents=True,exist_ok=True)
    command=['make','-s','-B','-C','firmware','-j4',f'CROSS_COMPILE={args.cross}',
             f'BUILD_DIR=../{directory.relative_to(ROOT).as_posix()}',f'EXTRA_CPPFLAGS={flags}']
    if heap: command.append('DYNAMIC_HEAP=1')
    if name.startswith('stack-'): command.append('EXTRA_CFLAGS=-Wno-unused-function -Wno-unused-variable')
    r=subprocess.run(command,cwd=ROOT,capture_output=True,text=True)
    (directory/'build.log').write_text(r.stdout+r.stderr,encoding='utf-8')
    if r.returncode: print(r.stdout+r.stderr);raise SystemExit(f'Build failed: {name}')
    source_id=subprocess.check_output(['python3','tools/build_id.py','--flags='+flags],cwd=ROOT,text=True).strip()
    build_sites(directory/'firmware.elf',args.cross,source_id,directory/'assert-sites.json')
    hashes={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in directory.glob('firmware.*') if p.suffix in ('.elf','.hex','.bin','.map')}
    manifest['variants'][name]={'flags':flags,'build_id':source_id,'directory':str(directory.relative_to(ROOT)),
        'sha256':hashes,'assert_sites_sha256':hashlib.sha256((directory/'assert-sites.json').read_bytes()).hexdigest(),
        'within_real_linker_limits':True}
    print(name+': PASS '+source_id)
manifest['variants'].update(standalone)
(ROOT/'build/variants.json').write_text(json.dumps(manifest,indent=2)+'\n')
