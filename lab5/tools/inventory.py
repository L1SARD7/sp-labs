"""Immutable reference identity and static budgets. Never runtime HWM."""
from pathlib import Path
import argparse,subprocess,re,json,hashlib
r=Path(__file__).resolve().parents[1];p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');a=p.parse_args();result={}
for role,base in [('lab3',r/'baseline/lab3-control'),('lab4',r/'baseline/lab4-reference'),('qp',r)]:
 d=base/'build';b=d/'firmware.bin';s=subprocess.check_output([a.cross+'nm','-n',str(d/'firmware.elf')],text=True);sy={x[2]:int(x[1],16) for x in re.finditer(r'^([0-9a-fA-F]+)\s+\w\s+(\S+)$',s,re.M)};ids=set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}',b.read_bytes()));assert len(ids)==1
 msp=sy['_estack']-sy['_stack_bottom'];v={'directory':str(d.relative_to(r)),'build_id':ids.pop(),'flash_bytes':b.stat().st_size,'data_bss_bytes':sy['_ebss']-0x20000000,'alignment_bytes':(-sy['_ebss'])%8,'msp_bytes':msp,'ram_with_msp_bytes':sy['_ebss']-0x20000000+(-sy['_ebss'])%8+msp}
 for ext in ['bin','elf','hex']:v[ext+'_sha256']=hashlib.sha256((d/('firmware.'+ext)).read_bytes()).hexdigest()
 result[role]=v
(r/'build/reference-images.json').write_text(json.dumps(result,indent=2)+'\n');print({k:(v['build_id'],v['flash_bytes'],v['ram_with_msp_bytes']) for k,v in result.items()})
