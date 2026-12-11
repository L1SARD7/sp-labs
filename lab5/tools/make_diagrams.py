"""State transitions and inheritance extracted from current handler bodies."""
from pathlib import Path
import re,subprocess,json
r=Path(__file__).resolve().parents[1];out=r/'docs/statecharts';out.mkdir(parents=True,exist_ok=True)
style='graph [fontname="DejaVu Sans",rankdir=TB,pad="0.2",bgcolor="white"]; node [fontname="DejaVu Sans",shape=box,style="rounded,filled",fillcolor="#eef4fa",color="#35546e",fontsize=11]; edge [fontname="DejaVu Sans",fontsize=9,color="#35546e"];'
counts={}
for filename in ['bus','sensor','logger','console','controller']:
 s=(r/'firmware/App'/(filename+'.c')).read_text();bodies={}
 for m in re.finditer(r'static QState (\w+)\([^;]+?\)\s*\{',s):
  depth=1;i=m.end()
  while depth:
   if s[i]=='{':depth+=1
   elif s[i]=='}':depth-=1
   i+=1
  bodies[m[1]]=s[m.end():i-1]
 names=[n for n in bodies if '_' in n and not n.endswith('_initial')];edges=set();inherit=[];initial=[]
 for name,body in bodies.items():
  for target in re.findall(r'Q_TRAN\(&([A-Za-z0-9_]+)\)',body):
   if name.endswith('_initial'):initial.append(target)
   elif name in names:edges.add((name,target,'Q_TRAN'))
  for parent in re.findall(r'Q_SUPER\(&([A-Za-z0-9_]+)\)',body):
   if name in names and parent!='QHsm_top':inherit.append((name,parent))
 if filename=='controller':
  for target in ['Controller_s1','Controller_s2','Controller_s3']:edges.add(('Controller_root',target,'COMMAND / TX_ACK -> go'))
 lines=['digraph G {',style,'label="'+filename.capitalize()+': solid = transition; dashed = superstate";','init [shape=point];']
 for n in names:lines.append(n+' [label="'+n+'"'+(',fillcolor="#c8dceb"' if n.endswith(('_active','_ready','_root')) else '')+'];')
 for n in initial:lines.append('init -> '+n+' [label="initial"];')
 for n,t,l in sorted(edges):lines.append(n+' -> '+t+' [label="'+l+'"];')
 for n,t in inherit:lines.append(n+' -> '+t+' [style=dashed,label="super",color="#8999a8",constraint=false];')
 lines.append('}');p=out/(filename+'.dot');p.write_text('\n'.join(lines)+'\n');subprocess.run(['dot','-Tsvg',str(p),'-o',str(p.with_suffix('.svg'))],check=True)
 counts[filename]={'states_including_superstates':len(names),'drawn_transition_edges':len(edges),'inheritance_edges':len(inherit),'initial_edges':len(initial)}
extra={
'interaction':'''rankdir=LR; label="QP/C product events and owners";
ISR [label="UART / PA9 / tick ISR",fillcolor="#fceccf"];Console [label="Console QP2 / native2\\nUART owner"];Controller [label="Controller QP4 / native4\\njournal / lid / S1-S3"];Sensor [label="Sensor QP3 / native3\\nADC, MPU policy"];Bus [label="Bus QP5 / native4\\nI2C owner"];Logger [label="Logger QP1 / native1\\nSPI NOR owner"];
ISR -> Console [label="COMMAND / TX_DONE"];ISR -> Controller [label="PROBE"];Console -> Controller [label="COMMAND / TX_ACK"];Sensor -> Bus [label="BUS_REQ"];Bus -> Sensor [label="BUS_DONE"];Sensor -> Controller [label="publish SAMPLE"];Controller -> Logger [label="SAVE / VERIFY / CANCEL"];Logger -> Controller [label="SAVE_DONE"];Controller -> Console [label="TEXT"];Logger -> Console [label="TEXT SAVED"];
''',
's3-sequence':'''label="S3 code sequence; validate actual chronology with Wokwi VCD";
a [label="Controller: HOUSE reaches next_save"];b [label="Logger: immutable SAVE, GO high, ERASE"];c [label="Logger: QTimeEvt polling, no handler wait"];d [label="source-v5: UART burst + delayed PA9 EVENT",fillcolor="#fceccf"];e [label="EXTI ISR: post immutable PROBE",fillcolor="#fceccf"];f [label="Controller: REACT GPIO + EVT timestamp"];g [label="Sensor / Bus: I2C sampling continues"];h [label="Logger: program chunks, commit, verify"];i [label="SAVE_DONE -> Controller -> Console TEXT"];
a -> b [label="SAVE(image,token)"];b -> c;b -> d [label="physical GO & EN"];d -> e [label="PA9 rising edge"];e -> f [label="FromISR"];c -> g [style=dashed,label="independent progress"];c -> h [label="WIP=0"];g -> h [style=dashed];f -> h [style=dashed];h -> i;
'''}
for n,body in extra.items():
 p=out/(n+'.dot');p.write_text('digraph G {\n'+style+'\n'+body+'}\n');subprocess.run(['dot','-Tsvg',str(p),'-o',str(p.with_suffix('.svg'))],check=True)
(out/'counts.json').write_text(json.dumps(counts,indent=2)+'\n');print(counts)
