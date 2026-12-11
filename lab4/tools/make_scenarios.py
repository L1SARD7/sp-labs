"""Generate reproducible, paired LR3/LR4 CI cases; no invented run results."""
from pathlib import Path
import json
import yaml

ROOT=Path(__file__).resolve().parents[1]
DEST=ROOT/'tests/scenarios'
DEST.mkdir(parents=True,exist_ok=True)

def write(name,steps):
    (DEST/(name+'.yaml')).write_text(yaml.safe_dump({'name':'LR3 LR4 '+name,'version':1,'steps':steps},sort_keys=False),encoding='utf-8')
def command(text,wait=None,echo=True):
    steps=[{'write-serial':list((text+'\r').encode('ascii'))}]
    if echo:steps.append({'wait-serial':'CMD received="'+text+'"'})
    if wait:steps.append({'wait-serial':wait})
    return steps
def setup():
    return [{'wait-serial':'CONSOLE_READY'}]+command('auto off')+command('period 20')
def control(part,name,value):return {'set-control':{'part-id':part,'name':name,'value':value}}

# Smoke is a diagnostic, not a timing baseline. Avoid pausing the simulator
# inside every UART reply while the next command is injected. Retain the two
# boundary waits; Run-LR4.ps1 validates every expected response in the log.
steps=[{'wait-serial':'CONSOLE_READY'},{'delay':'200ms'}]
for text,pause in [('auto off','150ms'),('period 20','150ms'),
                   ('status','250ms'),('save','1500ms'),
                   ('verify','250ms'),('os bench','600ms'),('tasks','500ms')]:
    steps+=command(text,echo=False)+[{'delay':pause}]
steps+=command('stats',echo=False)+[{'wait-serial':'END_REPORT'},{'delay':'100ms'}]
write('smoke',steps)
for s in [1,2,3]:
    write('baseline-s'+str(s),setup()+command('s'+str(s),'DONE suite_finished=1')+command('verify','SAVED status=OK')+command('log','LOG_END')+command('status','mpu=OK'))
for ms in [20,10,5,2,1]:
    write('frequency-'+str(ms),setup()+command('period '+str(ms))+command('s1','DONE suite_finished=1'))
# Heap/stack high-water snapshots at start and end of the same hour are explicit.
write('soak',setup()+command('soak','DONE suite_finished=1')+command('verify','SAVED status=OK')+command('status','mpu=OK'))
write('soak-rtos',setup()+command('tasks','END_TASKS')+command('soak','DONE suite_finished=1')+command('tasks','END_TASKS')+command('verify','SAVED status=OK')+command('status','mpu=OK'))
write('trace',setup()+command('s3','RUN scenario=S3')+[{'delay':'5000ms'}])
for bus,status,code in [('sda','BUS',3),('scl','TIMEOUT',2)]:
    steps=[control(bus+'_clamp','pressed',0)]+setup()+command('status','mpu=OK')
    steps+=[control(bus+'_clamp','pressed',1),{'wait-serial':f'type=MPU_FAULT value={code} crc=OK'},{'delay':'2000ms'}]
    steps+=command('status','mpu='+status)+command('stats','END_REPORT')
    steps+=[control(bus+'_clamp','pressed',0),{'wait-serial':'type=MPU_RECOVERED value=0 crc=OK'},{'delay':'1000ms'}]
    steps+=command('status','mpu=OK')+command('log','LOG_END')+command('stats','END_REPORT')
    write(bus+'-fault',steps)
steps=[control('sda_clamp','pressed',1)]+setup()+command('status','mpu=BUS')+command('stats','END_REPORT')
steps+=[control('sda_clamp','pressed',0),{'wait-serial':'type=MPU_RECOVERED value=0 crc=OK'}]
steps+=command('status','mpu=OK')+command('log','LOG_END')+command('stats','END_REPORT')
write('startup-bus',steps)
steps=setup()
for i in range(40):
    steps += [control('imu','accelZ',2.2),{'delay':'80ms'},control('imu','accelZ',1),{'delay':'80ms'}]
steps+=command('log','LOG_END')+command('save','SAVE t_us=')+command('verify','records=32')
write('ring',steps)
write('os-tests',[{'wait-serial':'CONSOLE_READY'}]+command('os all','DONE os_tests_finished=1',echo=False))
write('stack-fault',[{'wait-serial':'FATAL stack_overflow'}])
write('stack-unchecked',[{'wait-serial':'OVERFLOW_UNCHECKED'}])
write('heap-fault',[{'wait-serial':'FATAL heap_exhausted'}])

cases={}
def case(name,scenario,diagram='diagram.json',variant='normal',timeout=90000,kind='diagnostic'):
    cases[name]={'scenario':'tests/scenarios/'+scenario+'.yaml','diagram':diagram,'variant':variant,'timeout_ms':timeout,'kind':kind}
case('smoke','smoke','tests/diagrams/smoke.json',timeout=20000)
for s in [1,2,3]:case('baseline-s'+str(s),'baseline-s'+str(s),kind='baseline-60s')
for ms in [20,10,5,2,1]:case('frequency-'+str(ms),'frequency-'+str(ms),kind='frequency-60s')
case('soak','soak','tests/diagrams/hour.json',timeout=3660000,kind='hour')
case('soak-rtos','soak-rtos','tests/diagrams/hour.json',timeout=3660000,kind='hour')
case('trace','trace','tests/diagrams/trace.json',timeout=15000,kind='task-trace-fragment')
for signal in ['sda','scl']:case(signal+'-fault',signal+'-fault','tests/diagrams/'+signal+'.json',timeout=20000)
case('startup-bus','startup-bus','tests/diagrams/startup-bus.json',timeout=15000)
case('ring','ring',timeout=25000)
for s in [1,3]:case('impact-s'+str(s),'impact-s'+str(s)+'-30','tests/diagrams/impact.json',kind='30-external-40ms-impacts')
case('tick100-s3','baseline-s3',variant='tick100',kind='tick-rate-60s')
for name in ['os-tests','stack-fault','stack-unchecked','heap-fault']:case(name,name,variant=name,timeout=20000)
for name,definition in cases.items():
    if name in ['smoke','trace','soak-rtos','os-tests','stack-fault','stack-unchecked','heap-fault']:
        continue
    source=ROOT/definition['scenario']
    document=yaml.safe_load(source.read_text())
    document['name']+=' FreeRTOS task metrics after run'
    document['steps']+=command('tasks','END_TASKS')
    destination=source.with_name(source.stem+'-rtos.yaml')
    destination.write_text(yaml.safe_dump(document,sort_keys=False),encoding='utf-8')
    definition['rtos_scenario']=destination.relative_to(ROOT).as_posix()
(ROOT/'tests/cases.json').write_text(json.dumps(cases,indent=2)+'\n')
print(f'{len(cases)} CI cases prepared')
