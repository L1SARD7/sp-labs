"""Compile real ARM images and preserve size/hash identities; Wokwi is separate."""
from pathlib import Path
import argparse,subprocess,json,re,hashlib
root=Path(__file__).resolve().parents[1];p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');p.add_argument('--only',nargs='*');a=p.parse_args()
defs={'normal':('',False),'tick200':('-DLR4_TICK_HZ=200',False),'trace':('-DLR5_TRACE_PINS',False),'power-cut':('-DLR5_POWER_CUT -DLR5_RESET_GUARD=1',False)}
names=['owner','mutex','logger-block','bus-block','chunks','long-rtc','controller-chunks','controller-rtc','queue-strict','queue-margin','pool-strict','pool-margin','starve','stack']
for i,n in enumerate(names,1):defs[n]=('-DLR5_EXPERIMENT='+str(i),True)
out=root/'build';out.mkdir(exist_ok=True);path=out/'lr5-variants.json'
m={'kernel':'FreeRTOS V11.1.0','framework':'QP/C 8.1.6','compiler':'Arm GNU 13.3.Rel1','cpu_hz':48000000,'uart_baud':115200,'variants':{}}
if path.exists():m['variants']=json.loads(path.read_text())['variants']
for n in a.only or defs:
 flags,diag=defs[n];directory='build' if n=='normal' else 'variants/'+n;dest=root/directory;dest.mkdir(parents=True,exist_ok=True)
 cmd=['make','-C',str(root/'firmware')]
 if n=='power-cut':cmd+=['-f','Makefile','-f','../tests/powercut/reset.mk']
 if n=='trace':cmd+=['-f','Makefile','-f','../tests/trace/trace.mk']
 cmd+=['-j4','CROSS_COMPILE='+a.cross,'BUILD_DIR=../'+directory,'EXTRA_CPPFLAGS='+flags]
 if diag:cmd+=['PROFILE=diagnostic']
 r=subprocess.run(cmd,capture_output=True,text=True);(dest/'build.log').write_text(r.stdout+r.stderr)
 if r.returncode:print((r.stdout+r.stderr)[-5500:]);raise SystemExit('Build failed '+n)
 b=dest/'firmware.bin';e=dest/'firmware.elf';ids=set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}',b.read_bytes()));assert len(ids)==1
 expected=subprocess.check_output(['python3',str(root/'tools/build_id.py'),'--flags='+flags],text=True).strip()
 assert ids=={expected},(n,'stale source identity',ids,expected)
 syms=subprocess.check_output([a.cross+'nm','-n',str(e)],text=True);s={x[2]:int(x[1],16) for x in re.finditer(r'^([0-9a-fA-F]+)\s+\w\s+(\S+)$',syms,re.M)}
 msp=s['_estack']-s['_stack_bottom'];ram=s['_ebss']-0x20000000+(-s['_ebss'])%8+msp
 assert b.stat().st_size<=32768 and ram<=12288
 d={'directory':directory,'build_id':ids.pop(),'profile':'diagnostic' if diag else 'product','flags':flags,'flash_bytes':b.stat().st_size,'ram_with_msp_bytes':ram,'msp_bytes':msp,'wokwi_run':'NOT_RUN'}
 for ext in ['bin','hex','elf']:d[ext+'_sha256']=hashlib.sha256((dest/('firmware.'+ext)).read_bytes()).hexdigest()
 
 m['variants'][n]=d;path.write_text(json.dumps(m,indent=2)+'\n');print(n,d['build_id'],d['flash_bytes'],ram,flush=True)
