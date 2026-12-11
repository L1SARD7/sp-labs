"""Audit linked ARM vectors/interposition and identity for every RTOS variant."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import struct
import subprocess

ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--cross',default='arm-none-eabi-');args=p.parse_args()
manifest=json.loads((ROOT/'build/variants.json').read_text())
checks=[]
for name,variant in manifest['variants'].items():
    if variant.get('kernel')=='NONE':continue
    directory=ROOT/variant['directory'];elf=directory/'firmware.elf'
    blob=(directory/'firmware.bin').read_bytes()
    for item,digest in variant['sha256'].items():
        assert hashlib.sha256((directory/item).read_bytes()).hexdigest()==digest,(name,item)
    assert hashlib.sha256((directory/'assert-sites.json').read_bytes()).hexdigest()==variant['assert_sites_sha256']
    nm=subprocess.check_output([args.cross+'nm','-n',str(elf)],text=True)
    symbols={line.split()[-1]:int(line.split()[0],16) for line in nm.splitlines()
             if re.match(r'^[0-9a-fA-F]+ [A-Za-z] ',line)}
    listing=subprocess.check_output([args.cross+'objdump','-d',str(elf)],text=True)
    blocks={};current=None
    for line in listing.splitlines():
        match=re.match(r'^([0-9a-f]+) <([^>]+)>:',line)
        if match:current=match[2];blocks[current]=[]
        elif current:blocks[current].append(line)
    def block(symbol):return '\n'.join(blocks[symbol])
    assert struct.unpack_from('<I',blob)[0]==0x20003000
    for slot,symbol in [(11,'SVC_Handler'),(14,'__wrap_PendSV_Handler'),(15,'SysTick_Handler')]:
        assert struct.unpack_from('<I',blob,slot*4)[0]==symbols[symbol]|1,(name,slot)
    for symbol in ['ulSetInterruptMask','vClearInterruptMask','vPortEnterCritical','vPortExitCritical']:
        assert symbol not in symbols,(name,'unwrapped mask implementation survived',symbol)
    for symbol in ['__wrap_ulSetInterruptMask','__wrap_vClearInterruptMask',
                   '__wrap_vPortEnterCritical','__wrap_vPortExitCritical',
                   '__wrap_vTaskSwitchContext','rtos_mask_start']:
        assert symbol in symbols,(name,symbol)
    callers=[]
    for symbol,lines in blocks.items():
        if re.search(r'\b(?:bl|b\.n)\s+[0-9a-f]+ <vTaskSwitchContext>', '\n'.join(lines)):
            callers.append(symbol)
    # vTaskSuspend contains an upstream pre-scheduler-only direct call.
    # LTO inlines it into sensor_task in the deliberate stack-fault builds.
    # At runtime that branch is excluded by xSchedulerRunning; before start
    # our bootstrap nesting sentinel keeps external NVIC IRQs gated.
    allowed={'__wrap_vTaskSwitchContext'}
    if name in ('stack-fault','stack-unchecked'):allowed.add('sensor_task')
    assert '__wrap_vTaskSwitchContext' in callers and set(callers)<=allowed,(name,callers)
    assert '<__wrap_vTaskSwitchContext>' in block('PendSV_Handler')
    assert '<rtos_lock>' in block('metrics_now_us') and '<rtos_unlock>' in block('metrics_now_us')
    assert '<__wrap_ulSetInterruptMask>' in block('FreeRTOS_SysTick_Handler')
    assert '<__wrap_vClearInterruptMask>' in block('FreeRTOS_SysTick_Handler')
    install=block('xPortStartScheduler')
    assert f'0x{symbols["__wrap_PendSV_Handler"]|1:08x}' in install
    assert f'0x{symbols["SVC_Handler"]|1:08x}' in install
    guard=block('__wrap_PendSV_Handler')
    instructions=[]
    for line in guard.splitlines():
        m=re.match(r'\s+[0-9a-f]+:\s+(?:[0-9a-f]{4}\s+)+\s*([a-z][a-z0-9.]*)\s*(.*)',line)
        if m:instructions.append((m[1],m[2]))
    assert [x[0] for x in instructions]==['mrs','cmp','bne.n','ldr','ldr','cmp','bne.n','ldr','bx','ldr','movs','str','bx'],(name,instructions)
    assert instructions[0][1]=='r0, PRIMASK' and instructions[-1][1]=='lr'
    for literal in [symbols['PendSV_Handler']|1,symbols['lr4_port_nesting'],symbols['lr4_pendsv_deferred']]:
        assert f'0x{literal:08x}' in guard,(name,hex(literal))
    assert len(blob)<=32768 and symbols['_ebss']<=symbols['_stack_bottom']<=0x20003000
    (directory/'irqmask-disassembly.asm').write_text('\n\n'.join('<'+s+'>:\n'+block(s)
        for s in ['rtos_lock','rtos_unlock','__wrap_vPortEnterCritical','__wrap_vPortExitCritical',
                  'rtos_mask_start','__wrap_vTaskSwitchContext','__wrap_PendSV_Handler',
                  'PendSV_Handler','FreeRTOS_SysTick_Handler','xPortStartScheduler'])+'\n')
    checks.append({'variant':name,'build_id':variant['build_id'],'flash_image_bytes':len(blob),
                   'vector_interposition':'PASS','mask_interposition':'PASS','guard_encoding':'PASS',
                   'upstream_pre_scheduler_direct_callers':[c for c in callers if c!='__wrap_vTaskSwitchContext'],
                   'handler_installation_checks_retained':True,'identity':'PASS'})
document={'domain':'ELF_STATIC_BUILD_NOT_MCU','status':'PASS','checks':checks}
(ROOT/'build/irqmask-elf-checks.json').write_text(json.dumps(document,indent=2)+'\n')
print(json.dumps(document,indent=2))
