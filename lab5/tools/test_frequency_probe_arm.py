"""Exercise real QP allocation failure and the diagnostic fatal path on ARM.

GPIO/exception delivery and UART transmission time are not modeled. Pool,
allocator, nested mask code and formatting execute from the built image.
"""
from pathlib import Path
import hashlib,json,re,struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_MODE_MCLASS,UC_HOOK_CODE,UC_HOOK_MEM_READ,UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3,UC_ARM_REG_PC,UC_ARM_REG_SP,UC_ARM_REG_LR,UC_ARM_REG_XPSR
r=Path(__file__).resolve().parents[1];image=r/'build/frequency-probe/firmware.elf'
with image.open('rb') as f:
    elf=ELFFile(f);segments=[(p['p_vaddr'],p.data()) for p in elf.iter_segments() if p['p_type']=='PT_LOAD' and p['p_filesz']]
    symbols={s.name:s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}

class Target:
    def __init__(self):
        self.u=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS)
        for address,size in [(0x08000000,0x10000),(0x20000000,0x4000),(0xe000e000,0x1000)]:self.u.mem_map(address,size)
        for address,data in segments:self.u.mem_write(address,data)
        self.enabled=(1<<7)|(1<<27)|(1<<28);self.output='';self.stopped=False
        self.u.hook_add(UC_HOOK_MEM_READ,self.read);self.u.hook_add(UC_HOOK_MEM_WRITE,self.write)
        at=symbols['board_emergency_write']&~1
        self.u.hook_add(UC_HOOK_CODE,self.uart,begin=at,end=at)
    def read(self,u,access,address,size,value,data):
        if address==0xe000e100:u.mem_write(address,struct.pack('<I',self.enabled))
    def write(self,u,access,address,size,value,data):
        if address==0xe000e100:self.enabled|=value
        elif address==0xe000e180:self.enabled&=~value
    def uart(self,u,address,size,data):
        pointer=u.reg_read(UC_ARM_REG_R0);out=bytearray()
        while True:
            byte=bytes(u.mem_read(pointer+len(out),1))
            if byte==b'\0':break
            out.extend(byte)
            assert len(out)<512
        self.output+=out.decode('ascii')
        if 'END_FATAL\r\n' in self.output:self.stopped=True;u.emu_stop()
        else:u.reg_write(UC_ARM_REG_PC,u.reg_read(UC_ARM_REG_LR))
    def call(self,name,*args):
        for reg,value in zip([UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_R3],args):self.u.reg_write(reg,value)
        self.u.reg_write(UC_ARM_REG_SP,0x20003000);self.u.reg_write(UC_ARM_REG_LR,0x0800fff1)
        self.u.reg_write(UC_ARM_REG_XPSR,0x01000000)
        self.u.emu_start(symbols[name]|1,0x0800fff0,count=200000)
        assert self.stopped or self.u.reg_read(UC_ARM_REG_PC)==0x0800fff0,name
        return self.u.reg_read(UC_ARM_REG_R0)
    def setup(self,ao):
        self.u.mem_write(symbols['current'],struct.pack('<I',ao))
        self.call('QF_poolInit',symbols['small_pool'],8*32,32)
        assert self.call('QF_getPoolFree',1)==8

cases=[]
for ao in range(6):
    t=Target();t.setup(ao)
    pointers=[t.call('QF_newX_',32,0,4) for _ in range(8)]
    assert all(pointers) and len(set(pointers))==8
    assert t.call('QF_getPoolFree',1)==0
    assert t.call('QF_newX_',32,0,4)==0 and not t.output
    t.call('QF_newX_',32,0xffff,4)
    expected='FATAL qp module=qf_dyn id=630 ao='+str(ao)+(' p1free=0' if ao else '')+'\r\nEND_FATAL\r\n'
    assert t.output==expected,(ao,t.output)
    cases.append({'modeled_current_ao':ao,'observed_fatal':t.output,'strict_failed_at_allocation':9})
t=Target();t.setup(5);pointers=[t.call('QF_newX_',32,0,4) for _ in range(8)]
for pointer in pointers:t.call('QF_gc',pointer)
assert t.call('QF_getPoolFree',1)==8 and not t.output
receipt={'result':'PASS_LOCAL_ARM_ALLOC_FAILURE_CONTEXT','domain':'REAL_ALLOCATOR_AND_FATAL_CODE_MODELED_NVIC_AND_UART_NOT_WOKWI',
         'build_id':sorted(set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}',image.read_bytes()))),
         'elf_sha256':hashlib.sha256(image.read_bytes()).hexdigest(),'cases':cases,'gc_returns_all8_blocks':True,
         'scope':'Actual QF_poolInit/newX/getPoolFree/gc, nested mask and fatal-formatting instructions. Current AO IDs are injected test inputs; no inference about the failing actor of the original Wokwi capture.'}
(r/'build/frequency-probe/arm-validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({k:receipt[k] for k in ['result','build_id','gc_returns_all8_blocks']},indent=2))
