"""Actual ARM arithmetic against frozen LR4 mapping, not peripheral timing."""
from pathlib import Path
import argparse,subprocess,struct,random,json
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_MODE_MCLASS
from unicorn.arm_const import UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_LR,UC_ARM_REG_SP,UC_ARM_REG_PC
from elftools.elf.elffile import ELFFile
p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');p.add_argument('--product-runtime',action='store_true');a=p.parse_args();root=Path(__file__).resolve().parents[1];out=root/('build/math-runtime-arm' if a.product_runtime else 'build/math-arm');out.mkdir(parents=True,exist_ok=True)
f=['-mcpu=cortex-m0plus','-mthumb','-Oz','-ffunction-sections','-fdata-sections','-I'+str(root/'firmware/Devices'),'-I'+str(root/'firmware/Contracts')];obj=[]
for n in ['reference','fixed']:
 o=out/(n+'.o');obj.append(str(o));subprocess.run([a.cross+'gcc',*f,'-c',str(root/'tests/host'/('math_'+n+'.c')),'-o',str(o)],check=True)
if a.product_runtime:
 f+=['-Wl,--undefined=__udivmoddi4']
 for n in ('div32','div64'):
  o=out/(n+'.o');obj.append(str(o));subprocess.run([a.cross+'gcc',*f,'-c',str(root/'firmware/BSP'/(n+'.c')),'-o',str(o)],check=True)
e=out/'check.elf';subprocess.run([a.cross+'gcc',*f,*obj,'-nostartfiles','--specs=nano.specs','--specs=nosys.specs','-Wl,-Ttext=0x100000,--entry=ntc_ref,--gc-sections,--undefined=ntc_fixed,--undefined=norm_ref,--undefined=norm_fixed','-lm','-lc','-lgcc','-o',str(e)],check=True)
u=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS);u.mem_map(0x100000,0x40000);u.mem_map(0x20000000,0x20000)
with e.open('rb') as f:
 elf=ELFFile(f)
 for s in elf.iter_segments():
  if s['p_type']=='PT_LOAD' and s['p_filesz']:u.mem_write(s['p_vaddr'],s.data())
 syms={s.name:s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
def call(n,v):
 u.reg_write(UC_ARM_REG_R0,v);u.reg_write(UC_ARM_REG_R1,0x20001000);u.mem_write(0x20001000,b'\xf1\xd8');u.reg_write(UC_ARM_REG_SP,0x2001fff0);u.reg_write(UC_ARM_REG_LR,0x128001);u.emu_start(syms[n]|1,0x128000,count=100000);assert u.reg_read(UC_ARM_REG_PC)==0x128000
 return u.reg_read(UC_ARM_REG_R0),struct.unpack('<h',u.mem_read(0x20001000,2))[0]
for n in range(4096):
 x=call('ntc_ref',n);y=call('ntc_fixed',n);assert x[0]==y[0] and (x[0]!=0 or x[1]==y[1]),(n,x,y)
r=random.Random(61031);values={0,1,4,3998000,3998001,3238200,3238201,48000000}
for k in range(1,6930,7):values.update(n for d in range(-5,6) if 0<=(n:=k*k+k+d)<=48000000)
values.update(r.randrange(48000001) for _ in range(4000))
for n in values:assert call('norm_ref',n)[0]==call('norm_fixed',n)[0],n
j={'result':'PASS','domain':'ARM_INSTRUCTION_EMULATION_NOT_MCU_TIMING','product_division_runtime':a.product_runtime,'adc_codes':4096,'adc_mismatches':0,'norm_cases':len(values),'norm_mismatches':0};(out/'validation.json').write_text(json.dumps(j,indent=2)+'\n');print(j)
