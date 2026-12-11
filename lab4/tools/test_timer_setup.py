"""Check exact production timer setup against a register model, not MCU timing."""
from pathlib import Path
import subprocess,os,json
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/host';OUT.mkdir(parents=True,exist_ok=True)
source=(ROOT/'firmware/RTOS/rtos_app.c').read_text()
a=source.index('void vPortSetupTimerInterrupt(void)');b=source.index('{',a)+1;depth=1
while depth:
    depth+=(source[b]=='{')-(source[b]=='}');b+=1
prefix='#include <stdint.h>\n#include <assert.h>\n#include <stdio.h>\ntypedef struct { uint32_t CTRL,LOAD,VAL; } FakeSysTick;\nstatic FakeSysTick tick;\n#define SysTick (&tick)\n#define SysTick_CTRL_CLKSOURCE_Msk 4U\n#define SysTick_CTRL_TICKINT_Msk 2U\n#define SysTick_CTRL_ENABLE_Msk 1U\n#define SysTick_IRQn (-1)\nstatic uint32_t priority_word, priority_writes;\nuint32_t SystemCoreClock=48000000;\nvoid HAL_NVIC_SetPriority(int irq,uint32_t p,uint32_t sub) {\n (void)irq;(void)sub;priority_word=(priority_word&0x00ffffffU)|((p<<6)<<24);++priority_writes;\n}\n'
checks='int main(void) {\n uint32_t setups[]={0xffff0000U,0xc0c00000U};\n for(unsigned i=0;i<2;++i) {\n  priority_word=setups[i];priority_writes=0;tick.CTRL=0;tick.LOAD=123;tick.VAL=456;\n  vPortSetupTimerInterrupt();\n  assert(priority_word==setups[i] && priority_writes==0);\n  assert(tick.LOAD==47999 && tick.CTRL==7 && tick.VAL==456);\n }\n puts("HOST_TIMER_SETUP PASS: exact production function preserves both port-priority encodings and VAL, sets 1kHz LOAD/CTRL.");\n}\n'
compiler=os.environ.get('HOST_CC','gcc')
for name,body in [('current',source[a:b]),('old',(ROOT/'tests/fixtures/timer-setup-old.c').read_text())]:
    code=OUT/('timer-setup-'+name+'.c');binary=OUT/('timer-setup-'+name)
    code.write_text(prefix+body+checks)
    subprocess.run([compiler,'-std=c11','-Wall','-Wextra','-Werror',str(code),'-o',str(binary)],check=True)
    run=subprocess.run([str(binary)],capture_output=True,text=True)
    (OUT/('timer-setup-'+name+'.log')).write_text(run.stdout+run.stderr)
    assert (run.returncode==0)==(name=='current'),name
result={'domain':'HOST_REGISTER_MODEL_NOT_MCU','status':'PASS','current':'preserves port raw priorities and VAL; correct 1kHz LOAD/CTRL','old_negative_control':'rejected','Wokwi_NVIC_implementation':'not established by this test'}
(OUT/'timer-setup-result.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result))
