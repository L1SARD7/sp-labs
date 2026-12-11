"""Normal AO contract, immutable upstream, build identities and RTC linkage."""
from pathlib import Path
import re,json,hashlib,subprocess,argparse,struct
r=Path(__file__).resolve().parents[1];p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');a=p.parse_args()
bad=[];states={};pattern=re.compile(r'\b(?:xSemaphore\w*|xQueue\w*|vTaskDelay\w*|\w*TaskNotify\w*|\w*EventGroup\w*|xTimer\w*|HAL_Delay)\s*\(')
for f in (r/'firmware/App').glob('*.c'):
 s=f.read_text()
 for i,line in enumerate(s.splitlines(),1):
  if pattern.search(line):bad.append((str(f.relative_to(r)),i,line))
 handlers=set(re.findall(r'static QState (\w+)\([^;]+?\)\s*\{',s))
 handlers={n for n in handlers if '_' in n and not n.endswith('_initial')}
 if handlers:states[f.name]=sorted(handlers)
assert not bad,bad
q=r/'firmware/Middlewares/qpc';checks=0
for line in (q/'qpc_8.1.6.sha256').read_text().splitlines():
 m=re.match(r'([a-f0-9]{64})\s+\*?(.+)',line)
 if m and (q/m[2]).is_file():assert hashlib.sha256((q/m[2]).read_bytes()).hexdigest()==m[1],m[2];checks+=1
assert checks>=100
kernel=r/'firmware/Middlewares/FreeRTOS';reference=r/'baseline/lab4-reference/firmware/Middlewares/FreeRTOS';kc=0
for f in kernel.rglob('*'):
 if f.is_file():assert f.read_bytes()==(reference/f.relative_to(kernel)).read_bytes();kc+=1
m=json.loads((r/'build/lr5-variants.json').read_text())
for n,d in m['variants'].items():
 for ext in ['bin','hex','elf']:assert hashlib.sha256((r/d['directory']/('firmware.'+ext)).read_bytes()).hexdigest()==d[ext+'_sha256'],(n,ext)
 assert d['flash_bytes']<=32768 and d['ram_with_msp_bytes']<=12288,n
# Inspect actual ARM bootstrap adapter and vtable, not just compiler flags.
from elftools.elf.elffile import ELFFile
boot_checks={}
for name,variant in m['variants'].items():
 with (r/variant['directory']/'firmware.elf').open('rb') as stream:
  elf=ELFFile(stream);syms=list(elf.get_section_by_name('.symtab').iter_symbols())
  entry=next(s for s in syms if s.name=='task_entry')
  starts=[s for s in syms if s.name.startswith('QActive_start') and s['st_size']]
  def bytes_of(symbol):
   sec=elf.get_section(symbol['st_shndx']);off=(symbol['st_value']&~1)-sec['sh_addr']
   return sec.data()[off:off+symbol['st_size']]
  assert any(struct.pack('<I',entry['st_value']|1) in bytes_of(s) for s in starts),(name,'QP task does not point to BSP adapter')
  dis=subprocess.check_output([a.cross+'objdump','-d','--disassemble=task_entry',str(r/variant['directory']/'firmware.elf')],text=True)
  mask=dis.find('<rtos_mask_start>');dispatch=dis.find('blx',mask)
  assert mask>=0 and dispatch>mask,(name,'bootstrap mask must release before original task entry')
  boot_checks[name]=True
with (r/'build/firmware.elf').open('rb') as f:
 e=ELFFile(f);symbols=list(e.get_section_by_name('.symtab').iter_symbols());wrapper=next(s['st_value'] for s in symbols if s.name=='__wrap_QHsm_dispatch_');linked=False
 for s in symbols:
  if s.name.startswith('vtable.'):
   sec=e.get_section(s['st_shndx']);offset=s['st_value']-sec['sh_addr'];ptr=struct.unpack('<4I',sec.data()[offset:offset+16]);linked|=ptr[1]==(wrapper|1)
 assert linked,'RTC wrapper missing from actual QActive vtable'
result={'result':'PASS','normal_forbidden_api':bad,'states':states,'state_count_including_superstates':sum(map(len,states.values())),'qpc_upstream_hashes':checks,'unchanged_freertos_files':kc,'variant_count':len(m['variants']),'rtc_vtable_wrapper':linked,'bootstrap_task_adapter':boot_checks,'wokwi_runs':{name:d.get('wokwi_run','NOT_RUN') for name,d in m['variants'].items()}}
(r/'build/qp-audit.json').write_text(json.dumps(result,indent=2)+'\n');print(result)
