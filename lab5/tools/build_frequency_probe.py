"""Build one failure-context helper; keep the18 measured images unchanged."""
from pathlib import Path
import argparse,hashlib,json,re,subprocess
p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');a=p.parse_args()
r=Path(__file__).resolve().parents[1];dest=r/'build/frequency-probe';dest.mkdir(exist_ok=True)
manifest=json.loads((r/'build/lr5-variants.json').read_text());flags='-DLR5_OOM_CONTEXT'
cmd=['make','-C',str(r/'firmware'),'-f','Makefile','-f','../tests/frequency-probe/probe.mk','-j4','CROSS_COMPILE='+a.cross,'BUILD_DIR=../build/frequency-probe','EXTRA_CPPFLAGS='+flags]
run=subprocess.run(cmd,capture_output=True,text=True);(dest/'build.log').write_text(run.stdout+run.stderr)
if run.returncode:print((run.stdout+run.stderr)[-6000:]);raise SystemExit(run.returncode)
expected=subprocess.check_output(['python3',str(r/'tools/build_id.py'),'--flags='+flags],text=True).strip()
payload=(dest/'firmware.bin').read_bytes();assert set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}',payload))=={expected}
nm=subprocess.check_output([a.cross+'nm','-n',str(dest/'firmware.elf')],text=True)
symbols={x[2]:int(x[1],16) for x in re.finditer(r'^([0-9a-fA-F]+)\s+\w\s+(\S+)$',nm,re.M)}
ram=symbols['_ebss']-0x20000000+(-symbols['_ebss'])%8+symbols['_estack']-symbols['_stack_bottom']
assert len(payload)<=32768 and ram<=12288
unchanged={}
for name,d in manifest['variants'].items():
    for ext in ['elf','bin','hex']:assert hashlib.sha256((r/d['directory']/('firmware.'+ext)).read_bytes()).hexdigest()==d[ext+'_sha256']
    unchanged[name]={'build_id':d['build_id'],'elf_sha256':d['elf_sha256']}
info={'result':'LOCAL_BUILT_CONTEXT_HELPER_NOT_TARGET_RUN','directory':'build/frequency-probe','build_id':expected,'flags':flags,
      'flash_bytes':len(payload),'ram_with_msp_bytes':ram,'wokwi_run':'NOT_RUN','unchanged_measured_images':unchanged,
      'source_assets':{str(s.relative_to(r)):hashlib.sha256(s.read_bytes()).hexdigest() for s in sorted((r/'tests/frequency-probe').glob('*')) if s.is_file()},
      'scope':'Only bounded fatal-context readout and shorter duplicate startup text. No changes to pools, task priorities, sampling or event ownership. Not a fix or timing-equivalent benchmark replacement.'}
for ext in ['elf','bin','hex']:info[ext+'_sha256']=hashlib.sha256((dest/('firmware.'+ext)).read_bytes()).hexdigest()
(dest/'image.json').write_text(json.dumps(info,indent=2)+'\n')
print(json.dumps({k:info[k] for k in ['result','build_id','flash_bytes','ram_with_msp_bytes']},indent=2))
