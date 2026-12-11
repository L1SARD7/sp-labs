"""Compile production startup C, compare GPIO/clock/NVIC arguments and MMIO.

HAL services are recording sinks. This proves equivalent setup requests,
not peripheral readiness, electrical behavior, or a successful Wokwi boot.
"""
from pathlib import Path
import argparse,subprocess,json,struct,hashlib
from elftools.elf.elffile import ELFFile
from unicorn import Uc,UC_ARCH_ARM,UC_MODE_THUMB,UC_MODE_MCLASS,UC_HOOK_CODE,UC_HOOK_MEM_READ,UC_HOOK_MEM_WRITE
from unicorn.arm_const import UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2,UC_ARM_REG_SP,UC_ARM_REG_PC,UC_ARM_REG_LR
p=argparse.ArgumentParser();p.add_argument('--cross',default='arm-none-eabi-');p.add_argument('--baseline-dir',type=Path);a=p.parse_args()
r=Path(__file__).resolve().parents[1];fw=r/'firmware';out=r/'build/gpio-config';out.mkdir(exist_ok=True)
stub=out/'hal-sinks.c';stub.write_text('''#include "board_stm32.h"
#include "bsp.h"
uint32_t SystemCoreClock=48000000;volatile uint32_t uwTick;
HAL_StatusTypeDef HAL_Init(void){return HAL_OK;}
HAL_StatusTypeDef HAL_RCC_OscConfig(const RCC_OscInitTypeDef *p){(void)p;return HAL_OK;}
HAL_StatusTypeDef HAL_RCC_ClockConfig(const RCC_ClkInitTypeDef *p,uint32_t latency){(void)p;(void)latency;return HAL_OK;}
void HAL_GPIO_Init(GPIO_TypeDef *g,const GPIO_InitTypeDef *p){(void)g;(void)p;}
void HAL_GPIO_WritePin(GPIO_TypeDef *g,uint16_t p,GPIO_PinState s){(void)g;(void)p;(void)s;}
void HAL_NVIC_SetPriority(IRQn_Type i,uint32_t p,uint32_t sub){(void)i;(void)p;(void)sub;}
void HAL_NVIC_EnableIRQ(IRQn_Type i){(void)i;}
void HAL_Delay(uint32_t n){(void)n;}
void bsp_i2c_release(void){}
''')
ld=out/'probe.ld';ld.write_text('ENTRY(bsp_init)\nSECTIONS{.text 0x100000 : {*(.text*) *(.rodata*)}\n.ARM : {*(.ARM.exidx*)}\n.data 0x20000000 : {*(.data*)}\n.bss : {*(.bss*) *(COMMON)}}\n_stack_bottom = 0x20002800;\n_estack = 0x20003000;\n')
inc=['BSP','App','Devices','Contracts','Platform','Core/Inc','Drivers/STM32C0xx_HAL_Driver/Inc','Drivers/STM32C0xx_HAL_Driver/Inc/Legacy','Drivers/CMSIS/Device/ST/STM32C0xx/Include','Drivers/CMSIS/Include','Middlewares/FreeRTOS/include','Middlewares/FreeRTOS/portable/GCC/ARM_CM0','Middlewares/qpc/include','Middlewares/qpc/ports/freertos']
def measure(base,name):
 image=out/(name+'.elf')
 sources=[base/'firmware/BSP'/n for n in ('board_min.c','bsp.c')]+[fw/'App/text.c',stub]
 cmd=[a.cross+'gcc','-mcpu=cortex-m0plus','-mthumb','-std=c11','-Oz','-g','-ffunction-sections','-fdata-sections','-DSTM32C031xx','-DUSE_HAL_DRIVER','-DLAB5_QPC','-DBUILD_ID="GPIOPROBE"']+['-I'+str(fw/x) for x in inc]+list(map(str,sources))+['-nostartfiles','--specs=nano.specs','--specs=nosys.specs','-Wl,--gc-sections','-T'+str(ld),'-o',str(image)]
 c=subprocess.run(cmd,capture_output=True,text=True);assert not c.returncode,c.stderr
 u=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS)
 for address,size in ((0x100000,0x10000),(0x20000000,0x10000),(0x40000000,0x30000),(0x50000000,0x10000),(0xE000E000,0x1000)):u.mem_map(address,size)
 with image.open('rb') as s:
  elf=ELFFile(s)
  for seg in elf.iter_segments():
   if seg['p_type']=='PT_LOAD' and seg['p_filesz']:u.mem_write(seg['p_vaddr'],seg.data())
  syms={v.name:v['st_value'] for v in elf.get_section_by_name('.symtab').iter_symbols()}
 calls=[];writes=[]
 def sink(u,addr,size,kind):
  x,y,z=[u.reg_read(v) for v in (UC_ARM_REG_R0,UC_ARM_REG_R1,UC_ARM_REG_R2)]
  if kind=='HAL_GPIO_Init':calls.append([kind,x,list(struct.unpack('<5I',u.mem_read(y,20)))])
  elif kind=='HAL_RCC_OscConfig':calls.append([kind,list(struct.unpack('<7I',u.mem_read(x,28)))])
  elif kind=='HAL_RCC_ClockConfig':calls.append([kind,list(struct.unpack('<5I',u.mem_read(x,20))),y])
  elif kind=='HAL_NVIC_SetPriority':calls.append([kind,x,y,z])
  elif kind in ('HAL_NVIC_EnableIRQ','HAL_Delay'):calls.append([kind,x])
  elif kind=='HAL_GPIO_WritePin':calls.append([kind,x,y,z])
  u.reg_write(UC_ARM_REG_R0,0);u.reg_write(UC_ARM_REG_PC,u.reg_read(UC_ARM_REG_LR))
 for n in ('HAL_Init','HAL_RCC_OscConfig','HAL_RCC_ClockConfig','HAL_GPIO_Init','HAL_GPIO_WritePin','HAL_NVIC_SetPriority','HAL_NVIC_EnableIRQ','HAL_Delay'):
  address=syms[n]&~1;u.hook_add(UC_HOOK_CODE,sink,n,begin=address,end=address)
 def reading(u,access,address,size,value,data):
  if address==0x4000441c:u.mem_write(address,struct.pack('<I',192))
 def writing(u,access,address,size,value,data):
  if 0x40000000<=address<0x50010000:writes.append([address,size,value])
 u.hook_add(UC_HOOK_MEM_READ,reading);u.hook_add(UC_HOOK_MEM_WRITE,writing)
 u.reg_write(UC_ARM_REG_SP,0x20003000);u.reg_write(UC_ARM_REG_LR,0x10fff1)
 u.emu_start(syms['bsp_init']|1,0x10fff0,count=200000)
 assert u.reg_read(UC_ARM_REG_PC)==0x10fff0,'startup did not return'
 return {'calls':calls,'mmio_writes':writes,'source_sha256':{str(s.relative_to(base)):hashlib.sha256(s.read_bytes()).hexdigest() for s in sources[:2]},'probe_elf_sha256':hashlib.sha256(image.read_bytes()).hexdigest()}
reference=out/'reference.json'
if a.baseline_dir:reference.write_text(json.dumps(measure(a.baseline_dir,'reference'),indent=2)+'\n')
prior=json.loads(reference.read_text());current=measure(r,'current')
assert current['calls']==prior['calls'],(current['calls'],prior['calls'])
assert current['mmio_writes']==prior['mmio_writes'],'direct register writes changed'
receipt={'result':'PASS','domain':'ARM_COMPILED_PRODUCTION_STARTUP_WITH_RECORDING_HAL_SINKS_NOT_WOKWI','gpio_calls':sum(c[0]=='HAL_GPIO_Init' for c in current['calls']),'equivalent_clock_gpio_nvic_calls':True,'equivalent_direct_mmio_writes':True,'baseline':prior,'current':current}
(r/'build/gpio-config-arm-validation.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps({k:receipt[k] for k in ('result','domain','gpio_calls','equivalent_direct_mmio_writes')},indent=2))
