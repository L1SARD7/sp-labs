"""Verify physical byte-SPI accesses and one-byte TX queue storage in linked images."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import subprocess

ROOT=Path(__file__).resolve().parents[1]
def verify_wait_order(lines,nm):
    """Resolve literal bases and distinguish uwTick from the physical SPI SR."""
    tick=int(next(l.split()[0] for l in nm.splitlines() if l.split()[-1:] == ['uwTick']))
    words={int(a,16):int(v,16) for a,v in re.findall(r'^\s*([0-9a-f]+):.*\.word\s+0x([0-9a-f]+)',lines,re.M)}
    registers={};tick_loads=[]
    for line in lines.splitlines():
        literal=re.search(r'ldr\s+(r\d+), \[pc, #[0-9]+\].*@ \(([0-9a-f]+)',line)
        if literal:
            registers[literal[1]]=words[int(literal[2],16)];continue
        load=re.search(r'ldr\s+(r\d+), \[(r\d+), #([0-9]+)\]',line)
        if not load:continue
        base=registers.get(load[2]);address=base+int(load[3]) if base is not None else None
        if address==tick:tick_loads.append(int(line.split(':')[0],16))
        if address==0x40013008:
            assert len(tick_loads)>=2,'SPI SR is sampled before the loop clock'
            return {'start_and_loop_tick_reads_before_sr':len(tick_loads),'loop_tick_pc':hex(tick_loads[-1])}
        registers[load[1]]=None
    raise AssertionError('SPI SR read was not resolved')

p=argparse.ArgumentParser(description=__doc__);p.add_argument('--cross',default='arm-none-eabi-');args=p.parse_args()
manifest=json.loads((ROOT/'build/variants.json').read_text())
entries=[(n,ROOT/v['directory']) for n,v in manifest['variants'].items() if v.get('kernel')!='NONE']
entries.append(('lab3-control',ROOT/'baseline/lab3-control/build'))
results=[]
for name,directory in entries:
    elf=directory/'firmware.elf'
    listing=subprocess.check_output([args.cross+'objdump','-d',str(elf)],text=True)
    nm=subprocess.check_output([args.cross+'nm','-S','--radix=d',str(elf)],text=True)
    blocks={};current=None
    for line in listing.splitlines():
        m=re.match(r'^[0-9a-f]+ <([^>]+)>:',line)
        if m:current=m[1];blocks[current]=[]
        elif current:blocks[current].append(line)
    spi='\n'.join('\n'.join(lines) for symbol,lines in blocks.items()
                  if symbol.startswith(('spi_exchange','spi_poll8')))
    assert re.search(r'\bstrb\s+r\d+, \[r\d+, #12\]',spi),(name,'DR write not byte wide')
    assert re.search(r'\bldrb\s+r\d+, \[r\d+, #12\]',spi),(name,'DR read not byte wide')
    assert '0x40013000' in spi,(name,'SPI1 base')
    assert 'HAL_SPI_TransmitReceive' not in blocks,(name,'legacy byte HAL path retained')
    wait='\n'.join('\n'.join(lines) for symbol,lines in blocks.items() if symbol.startswith('wait_flag'))
    order=verify_wait_order(wait,nm)
    (directory/'io-disassembly.asm').write_text(spi+'\n'+wait+'\n')
    record={'name':name,'byte_dr_read_write':'PASS','legacy_hal_transfer_absent':True,
            'sha256_bin':hashlib.sha256((directory/'firmware.bin').read_bytes()).hexdigest(),
            'clock_before_spi_sr':order}
    if name!='lab3-control':
        sizes={}
        for line in nm.splitlines():
            parts=line.split()
            if len(parts)==4 and parts[2] in 'bBdD':sizes[parts[3].split('.')[0]]=int(parts[1])
        assert sizes['tx_frames']==5*192 and sizes['tx_bytes']==2 and sizes['urgent_bytes']==1,(name,sizes)
        record['fixed_pool_bytes']=sizes['tx_frames'];record['queue_storage_bytes']=3
    results.append(record)
for filename in ['spi_poll8.c','spi_poll8.h']:
    assert (ROOT/'firmware/Platform'/filename).read_bytes()==(ROOT/'baseline/lab3-control/firmware/Platform'/filename).read_bytes()
document={'domain':'ELF_STATIC_NOT_MCU','status':'PASS','checks':results,'paired_spi_sources_identical':True}
(ROOT/'build/io-elf-checks.json').write_text(json.dumps(document,indent=2)+'\n')
print(json.dumps(document,indent=2))
