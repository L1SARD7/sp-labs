"""Run real trace-switch ARM code with modeled clock and GPIO BSRR semantics.

The GPIO model checks both set- and reset-dominant simultaneous writes. This
is an encoding regression, not a target timing or Wokwi trace measurement.
"""
from pathlib import Path
import argparse, hashlib, json, re, struct
from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS, UC_HOOK_CODE, UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_SP, UC_ARM_REG_LR, UC_ARM_REG_PC

p=argparse.ArgumentParser();p.add_argument('--elf',type=Path);p.add_argument('--prior-elf',type=Path);a=p.parse_args()
r=Path(__file__).resolve().parents[1]
image=a.elf or r/'variants/trace/firmware.elf'
MASK=(1<<2)|(1<<6)|(1<<7)
def encoding(value):return ((value&1)<<2)|((value&6)<<5)

class Target:
    def __init__(self,path,policy):
        self.path=path;self.policy=policy
        with path.open('rb') as f:
            elf=ELFFile(f)
            segments=[(s['p_vaddr'],s.data()) for s in elf.iter_segments() if s['p_type']=='PT_LOAD' and s['p_filesz']]
            self.sym={s.name:s['st_value'] for s in elf.get_section_by_name('.symtab').iter_symbols()}
            offsets=[]
            for cu in elf.get_dwarf_info().iter_CUs():
                for die in cu.iter_DIEs():
                    name=die.attributes.get('DW_AT_name')
                    if die.tag!='DW_TAG_structure_type' or not name or name.value!=b'QActive':continue
                    for child in die.iter_children():
                        member=child.attributes.get('DW_AT_name')
                        if member and member.value==b'thread':offsets.append(child.attributes['DW_AT_data_member_location'].value)
            assert offsets and len(set(offsets))==1,offsets
            thread_offset=offsets[0]
        self.u=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS)
        for address,size in [(0x08000000,0x10000),(0x20000000,0x10000),(0x50000000,0x10000)]:self.u.mem_map(address,size)
        for address,data in segments:self.u.mem_write(address,data)
        self.u.mem_write(self.sym['running'],b'\1')
        self.handles={0:0x2000f000}
        for prio in range(1,6):
            obj=0x20004000+prio*64;handle=0x20008000+prio*64;self.handles[prio]=handle
            self.u.mem_write(obj+thread_offset,struct.pack('<I',handle))
            self.u.mem_write(self.sym['registry']+4*prio,struct.pack('<I',obj))
        self.words=[];self.odr=0
        at=self.sym['bsp_now']&~1
        self.u.hook_add(UC_HOOK_CODE,self.clock,begin=at,end=at)
        self.u.hook_add(UC_HOOK_MEM_WRITE,self.write)
    def clock(self,u,address,size,data):
        u.reg_write(UC_ARM_REG_R0,1000000);u.reg_write(UC_ARM_REG_R1,0)
        u.reg_write(UC_ARM_REG_PC,u.reg_read(UC_ARM_REG_LR))
    def write(self,u,access,address,size,value,data):
        if address!=0x50000418:return
        self.words.append(value);set_bits=value&0xffff;reset_bits=value>>16
        self.odr=((self.odr|set_bits)&~reset_bits) if self.policy=='reset_dominant' else ((self.odr&~reset_bits)|set_bits)
        self.odr&=0xffff
        u.mem_write(0x50000414,struct.pack('<I',self.odr))
    def switch(self,old,new,toggle):
        before=(0xa538&~(MASK|2))|encoding(old)|(toggle<<1)
        self.odr=before;self.words=[]
        self.u.mem_write(0x50000414,struct.pack('<I',before))
        self.u.reg_write(UC_ARM_REG_R0,self.handles[new]);self.u.reg_write(UC_ARM_REG_SP,0x20003000)
        self.u.reg_write(UC_ARM_REG_LR,0x0800fff1)
        self.u.emu_start(self.sym['rtos_trace_in']|1,0x0800fff0,count=10000)
        assert self.u.reg_read(UC_ARM_REG_PC)==0x0800fff0
        assert len(self.words)==1
        assert self.u.mem_read(self.sym['current'],4)==struct.pack('<I',new)
        return before,self.odr,self.words[0]

cases=[]
for policy in ['reset_dominant','set_dominant']:
    target=Target(image,policy)
    for old in range(6):
        for new in range(6):
            for toggle in range(2):
                before,after,word=target.switch(old,new,toggle)
                assert not ((word&0xffff)&(word>>16)),hex(word)
                assert after&MASK==encoding(new),(old,new,policy,hex(word),hex(after))
                assert after&2==(1-toggle)<<1
                assert after&~(MASK|2)==before&~(MASK|2)
                cases.append({'policy':policy,'old_id':old,'new_id':new,'pb1_before':toggle,'bsrr':word})
prior=[]
if a.prior_elf:
    target=Target(a.prior_elf,'reset_dominant')
    for new in range(1,6):
        before,after,word=target.switch(0,new,0)
        assert ((word&0xffff)&(word>>16))==encoding(new)
        assert after&MASK==0
        prior.append({'selected_id':new,'bsrr':word,'resulting_id_bits':after&MASK})
data={'result':'PASS_LOCAL_ARM_TRACE_GPIO_ONLY','domain':'REAL_ARM_TRACE_SWITCH_MODELED_CLOCK_AND_GPIO_NOT_WOKWI',
      'build_id':sorted(set(x.decode() for x in re.findall(rb'src-[0-9a-f]{12}',image.read_bytes()))),
      'elf_sha256':hashlib.sha256(image.read_bytes()).hexdigest(),'cases':cases,'case_count':len(cases),
      'prior_negative_control':prior,'wokwi_new_trace':'NOT_RUN',
      'scope':'Actual rtos_trace_in instructions; registry/object inputs, clock sink and both GPIO collision policies are modeled. No target timing or startup PASS.'}
(r/'build/trace-gpio-arm-validation.json').write_text(json.dumps(data,indent=2)+'\n')
print(json.dumps({k:data[k] for k in ['result','build_id','elf_sha256','case_count','prior_negative_control']},indent=2))
