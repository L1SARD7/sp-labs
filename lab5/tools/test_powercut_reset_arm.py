"""Actual ARM software-restart path with modeled core MMIO/completed SPI.

Preserved CONTROL=2 is a local regression scenario, not an observation of
Wokwi registers. Retained NOR and post-boot VERIFY require a target capture.
"""
from pathlib import Path
import hashlib,json,struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_MODE_MCLASS,UC_HOOK_CODE,UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_LR,UC_ARM_REG_PC,UC_ARM_REG_SP,UC_ARM_REG_MSP,UC_ARM_REG_PSP,UC_ARM_REG_CONTROL,UC_ARM_REG_PRIMASK
r=Path(__file__).resolve().parents[1];image=r/'variants/power-cut/firmware.elf'
with image.open('rb') as f:
 e=ELFFile(f);segments=[(s['p_paddr'],s.data()) for s in e.iter_segments() if s['p_type']=='PT_LOAD' and s['p_filesz']]
 syms={s.name:s['st_value'] for s in e.get_section_by_name('.symtab').iter_symbols()}
 dw=e.get_dwarf_info()
 logger=next(d.get_DIE_from_attribute('DW_AT_type') for cu in dw.iter_CUs() for d in cu.iter_DIEs() if d.tag=='DW_TAG_typedef' and d.attributes.get('DW_AT_name') and d.attributes['DW_AT_name'].value==b'Logger')
 def field(t,n):return next(d for d in t.iter_children() if d.attributes.get('DW_AT_name') and d.attributes['DW_AT_name'].value.decode()==n)
 def off(t,n):return field(t,n).attributes['DW_AT_data_member_location'].value
 transfer=field(logger,'transfer').get_DIE_from_attribute('DW_AT_type')
 while transfer.tag in ('DW_TAG_typedef','DW_TAG_const_type'):transfer=transfer.get_DIE_from_attribute('DW_AT_type')
 offsets={n:off(logger,n) for n in ('generation','offset','chunk','stage')};offsets['status']=off(logger,'transfer')+off(transfer,'status')
 size=logger.attributes['DW_AT_byte_size'].value
SYSTICK,ICER,ICPR,ICSR,AIRCR=0xE000E010,0xE000E180,0xE000E280,0xE000ED04,0xE000ED0C
regs=[('control',UC_ARM_REG_CONTROL),('msp',UC_ARM_REG_MSP),('psp',UC_ARM_REG_PSP),('sp',UC_ARM_REG_SP),('primask',UC_ARM_REG_PRIMASK)]
def sample(u):return {n:u.reg_read(reg) for n,reg in regs}
def machine(control=2):
 u=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS)
 for a,n in [(0x08000000,0x10000),(0x20000000,0x4000),(0xE000E000,0x1000),(0x40000000,0x30000)]:u.mem_map(a,n)
 for a,data in segments:u.mem_write(a,data)
 u.mem_write(0x20000000,b'\xa5'*0x3000)
 u.reg_write(UC_ARM_REG_MSP,0x20002f80);u.reg_write(UC_ARM_REG_PSP,0x20002240);u.reg_write(UC_ARM_REG_CONTROL,control)
 return u
examples=[]
for control in (0,2):
 u=machine(control);result={}
 def stop(u,a,n,data):result.update(sample(u));u.emu_stop()
 a=syms['HAL_InitTick']&~1;u.hook_add(UC_HOOK_CODE,stop,begin=a,end=a)
 u.emu_start(syms['Reset_Handler']|1,0,count=150000)
 overlap=result['control']==2 and result['msp']-32>=result['sp'];assert overlap==(control==2)
 examples.append({'modeled_initial_control':control,'at_hal_tick_setup':result,'modeled_irq_frame_overlaps_thread_stack':overlap})
cases=[]
for generation,position,expected in [(1,0,True),(0,0,False),(1,32,False),(2,0,False),(0xffffffff,0,False)]:
 u=machine();ctx,event=0x20000000,0x20002000;u.mem_write(ctx,bytes(size))
 for n,fmt,v in [('generation','<I',generation),('offset','<H',position),('chunk','<H',32)]:u.mem_write(ctx+offsets[n],struct.pack(fmt,v))
 u.mem_write(ctx+offsets['stage'],b'\1');u.mem_write(ctx+offsets['status'],b'\0');u.mem_write(event,b'\6\0\0\0')
 state={'enabled':0x3fffffff,'pending':0x3fffffff,'core_pending':0x14000000,'systick':7};writes=[];entry={};boot={};phase=['logger']
 def code(u,a,n,data):
  if a==(syms['progressing']&~1):u.reg_write(UC_ARM_REG_R0,0);u.reg_write(UC_ARM_REG_PC,u.reg_read(UC_ARM_REG_LR))
  elif a==(syms['lr5_powercut_reset']&~1):phase[0]='adapter'
  elif a==(syms['Reset_Handler']&~1):
   entry.update(sample(u));assert entry=={'control':0,'msp':0x20003000,'psp':0,'sp':0x20003000,'primask':0};assert not any(state.values());phase[0]='startup'
  elif a==(syms['HAL_InitTick']&~1):
   boot.update(sample(u));assert phase[0]=='startup' and boot['control']==0 and boot['sp']==boot['msp']
   assert struct.unpack('<I',u.mem_read(syms['lr4_port_nesting'],4))[0]==0xaaaaaaaa
   assert bytes(u.mem_read(syms['running'],1))==b'\0' and struct.unpack('<I',u.mem_read(syms['pxCurrentTCB'],4))[0]==0
   u.emu_stop()
 def write(u,access,a,n,v,data):
  assert a!=AIRCR,'Software restart must not use SYSRESETREQ'
  if phase[0]!='adapter' or a<0x40000000:return
  assert n==4 and u.reg_read(UC_ARM_REG_PRIMASK)==1;writes.append([a,v])
  if a==SYSTICK:state['systick']=v
  elif a==ICER:state['enabled']&=~v
  elif a==ICPR:state['pending']&=~v
  elif a==ICSR:
   if v&(1<<25):state['core_pending']&=~(1<<26)
   if v&(1<<27):state['core_pending']&=~(1<<28)
  else:raise AssertionError(('Unexpected peripheral/NOR access',hex(a)))
 u.hook_add(UC_HOOK_CODE,code);u.hook_add(UC_HOOK_MEM_WRITE,write)
 u.reg_write(UC_ARM_REG_R0,ctx);u.reg_write(UC_ARM_REG_R1,event);u.reg_write(UC_ARM_REG_LR,0x0800fff1)
 u.emu_start(syms['Logger_programming']|1,0x0800fff0,count=150000)
 assert bool(entry)==bool(boot)==expected
 if expected:assert [a for a,v in writes]==[SYSTICK,ICER,ICPR,ICSR]
 else:
  assert not writes and u.reg_read(UC_ARM_REG_PC)==0x0800fff0
  assert struct.unpack('<H',u.mem_read(ctx+offsets['offset'],2))[0]==position+32
 cases.append({'old_generation':generation,'completed_program_offset':position,'software_restart':expected,'adapter_core_writes':writes,'reset_entry':entry,'hal_tick_setup':boot})
m=json.loads((r/'build/lr5-variants.json').read_text())['variants']['power-cut'];assert hashlib.sha256(image.read_bytes()).hexdigest()==m['elf_sha256']
receipt={'result':'PASS_LOCAL_ARM_SOFTWARE_RESTART_ONLY','domain':'ACTUAL_ARM_LOGGER_TO_STARTUP_WITH_MODELED_CORE_AND_COMPLETED_SPI','build_id':m['build_id'],'elf_sha256':m['elf_sha256'],'restart_mechanism':'SOFTWARE_VECTOR_REENTRY_NOT_SYSRESETREQ','modeled_preserved_control_examples':examples,'cases':cases,'external_nor_write_or_erase_from_adapter':False,'aircr_access':False,'wokwi_recovery':'NOT_RUN','limits':['Preserved CONTROL is an explicit local regression scenario, not observed Wokwi register data.','Peripheral readiness, retained NOR and post-reboot verify require a real Wokwi capture.']}
(r/'build/powercut-reset-arm-validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({k:receipt[k] for k in ('result','build_id','restart_mechanism','wokwi_recovery')},indent=2))
