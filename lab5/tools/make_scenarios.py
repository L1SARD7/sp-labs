"""Reusable automated lab workloads. Console setup uses 20ms between bytes."""
from pathlib import Path
import json,copy,yaml
r=Path(__file__).resolve().parents[1];out=r/'tests/lr5';out.mkdir(exist_ok=True);cases={}
def send(s):
 a=[]
 for b in s.encode('ascii'):a.extend([{'write-serial':[b]},{'delay':'20ms'}])
 a.append({'write-serial':[13]});return a
# No delay after CR: arm the response wait immediately.
def write(name,steps,variant='normal',diagram='diagram.json',req=(),kind='baseline',fatal='',timeout=90000):
 p=out/(name+'.yaml');p.write_text(yaml.safe_dump({'name':'LR5 '+name,'version':1,'steps':steps},sort_keys=False));cases[name]={'scenario':str(p.relative_to(r)),'variant':variant,'diagram':diagram,'require':list(req),'kind':kind,'expected_fatal':fatal,'timeout_ms':timeout}
def suffix(name,steps):
 for role in ['lab4','qp']:
  a=copy.deepcopy(steps)+send('tasks')+[{'wait-serial':'END_TASKS'},{'delay':'150ms'}]
  if role=='qp':a+=send('qstat')+[{'wait-serial':'END_QSTAT'},{'delay':'100ms'}]
  p=out/(name+'-'+role+'.yaml');p.write_text(yaml.safe_dump({'name':'LR5 '+name+' '+role,'version':1,'steps':a},sort_keys=False));cases[name][role+'_scenario']=str(p.relative_to(r))
base=[{'wait-serial':'CONSOLE_READY'},{'delay':'200ms'}]+send('auto off')+[{'wait-serial':'CMD received="auto off"'}]
s=copy.deepcopy(base)+send('period 20')+[{'wait-serial':'CMD received="period 20"'}]+send('status')+[{'wait-serial':'mpu=OK'}]+send('save')+[{'wait-serial':'status=OK generation=1'},{'delay':'150ms'}]+send('verify')+[{'wait-serial':'SAVED status=OK'},{'delay':'150ms'}]+send('os bench')+[{'wait-serial':'OS_STAT name=notify_dispatch n=50'},{'delay':'150ms'}]+send('tasks')+[{'wait-serial':'END_TASKS'},{'delay':'150ms'}]+send('stats')+[{'wait-serial':'END_REPORT'},{'delay':'150ms'}]+send('qstat')+[{'wait-serial':'END_QSTAT'},{'delay':'100ms'}]
write('smoke',s,diagram='tests/diagrams/smoke.json',kind='smoke',timeout=20000,req=[r'BOOT lab=5 ',r'framework=QP/C-8\.1\.6',r'SELFTEST mpu=OK ntc=OK lid=CLOSED flash=OK',r'SAVE .*status=OK generation=1',r'SAVED status=OK generation=1 records=0',r'END_REPORT',r'END_TASKS',r'END_QSTAT',r'rx_bytes=59\b',r'COUNTS commands=8 .*rx_dropped=0 rx_ore=0',r'saves=1\b'])
for n in [1,2,3]:
 s=copy.deepcopy(base)+send('period 20')+send('s'+str(n))+[{'wait-serial':'DONE suite_finished=1'},{'delay':'150ms'}]+send('verify')+[{'wait-serial':'SAVED status=OK'}]+send('log')+[{'wait-serial':'LOG_END'}]+send('status')+[{'wait-serial':'mpu=OK'},{'delay':'150ms'}]
 name='baseline-s'+str(n);write(name,s,req=[r'END_REPORT',r'DONE suite_finished=1',r'SAVED status=OK']);suffix(name,s)
 if n==3:write('tick200-s3',s,'tick200',req=[r'END_REPORT',r'DONE suite_finished=1',r'SAVED status=OK']);suffix('tick200-s3',s)
for n in [20,10,5,2,1]:
 s=copy.deepcopy(base)+send('period '+str(n))+send('s1')+[{'wait-serial':'DONE suite_finished=1'},{'delay':'150ms'}]
 write('frequency-'+str(n),s,req=['imu_period_us='+str(n*1000),r'END_REPORT',r'DONE suite_finished=1'])
legacy=json.load(open(r/'tests/cases.json'))
for name in ['impact-s1','impact-s3','sda-fault','scl-fault','startup-bus','ring']:
 d=legacy[name];a=yaml.safe_load((r/d['scenario']).read_text())
 req=[r'END_REPORT']
 if name.startswith('impact'):req=[r'LOG_END',r'RECORD .*type=IMPACT',r'SAVED status=OK']
 if name.endswith('fault') or name=='startup-bus':req=[r'MPU_FAULT',r'MPU_RECOVERED',r'END_REPORT']
 if name=='ring':req=[r'LOG_BEGIN count=32',r'LOG_END',r'SAVED status=OK']
 write(name,a['steps'],diagram=d['diagram'],req=req,kind='functional',timeout=d['timeout_ms'])
s=copy.deepcopy(base)+send('period 20')+send('s3')+[{'wait-serial':'RUN scenario=S3'},{'delay':'5000ms'}];write('trace',s,'trace','tests/diagrams/qp-trace.json',[r'RUN scenario=S3'],'trace',timeout=20000)
s=copy.deepcopy(base)+send('save')+[{'wait-serial':'status=OK generation=1'},{'delay':'200ms'}]+send('qp late')+[{'wait-serial':'OP_TIMEOUT cancelled=1'},{'wait-serial':'LATE_IGNORED'},{'delay':'1000ms'}]+send('verify')+[{'wait-serial':'SAVED status=OK generation=1'},{'delay':'150ms'}]+send('save')+[{'wait-serial':'status=OK generation=2'}]+send('verify')+[{'wait-serial':'SAVED status=OK generation=2'},{'delay':'100ms'}];write('late',s,diagram='tests/diagrams/smoke.json',req=[r'OP_TIMEOUT cancelled=1',r'LATE_IGNORED',r'SAVED status=OK generation=2'],kind='diagnostic',timeout=20000)
names=['owner','mutex','logger-block','bus-block','chunks','long-rtc','controller-chunks','controller-rtc','queue-strict','queue-margin','pool-strict','pool-margin','starve','stack']
for name in names:
 fatal={'queue-strict':r'FATAL qp module=qf_port id=630','pool-strict':r'FATAL qp module=qf_dyn id=630','stack':r'FATAL qp module=stack_overflow'}.get(name,'')
 a=[{'wait-serial':'DIAG_READY'},{'delay':'200ms'}]+send('run')
 if name in ['controller-chunks','controller-rtc']:a += [{'delay':'5ms'},{'set-control':{'part-id':'probe','name':'value','value':1}}]
 a += [{'wait-serial':'END_FATAL' if fatal else 'DIAG_DONE'},{'delay':'200ms'}]
 req=[] if fatal else [r'DIAG_DONE']
 if name=='logger-block':req+=[r'ALARM_LATENCY']
 if name=='mutex':req+=[r'MUTEX_PI base=1 inherited_max=3 after_release=1']
 if name=='queue-margin':req+=[r'OVERFLOW accepted=3 lost=47 handled=3']
 if name=='pool-margin':req+=[r'OVERFLOW accepted=1 lost=49 handled=1 pool_free=1']
 if name in ['controller-chunks','controller-rtc']:req+=[r'PROBE_LATENCY']
 write(name,a,name,'tests/diagrams/qp-diagnostic.json',req,'negative-control' if fatal else 'diagnostic',fatal,20000)
s=copy.deepcopy(base)+[{'set-control':{'part-id':'imu','name':'accelZ','value':2.2}},{'wait-serial':'type=IMPACT'},{'set-control':{'part-id':'imu','name':'accelZ','value':1}},{'delay':'100ms'}]+send('save')+[{'wait-serial':'status=OK generation=1'},{'delay':'200ms'}]+send('save')+[{'wait-serial':'BOOT lab=5'},{'wait-serial':'CONSOLE_READY'},{'delay':'200ms'}]+send('verify')+[{'wait-serial':'SAVED status=OK generation=1 records=1'},{'delay':'200ms'}];write('power-cut',s,'power-cut','tests/diagrams/smoke.json',[r'SAVED status=OK generation=1 records=1'],'reset-during-program',timeout=20000)
s=copy.deepcopy(base)+send('period 20')+send('soak')+[{'wait-serial':'DONE suite_finished=1'},{'delay':'200ms'}]+send('verify')+[{'wait-serial':'SAVED status=OK'}]+send('log')+[{'wait-serial':'LOG_END'},{'delay':'100ms'}];write('soak',s,diagram='tests/diagrams/soak.json',req=[r'END_REPORT',r'DONE suite_finished=1',r'SAVED status=OK'],kind='soak',timeout=3700000);suffix('soak',s)
(out/'cases.json').write_text(json.dumps(cases,indent=2)+'\n');print('Generated',len(cases),'cases')
