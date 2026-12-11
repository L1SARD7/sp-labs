"""Dedicated 3-bit AO GPIO map, not the ordinary Lab3/4 analyzer map."""
from pathlib import Path
import argparse,csv,json,hashlib
import analyze_metrics as metrics
p=argparse.ArgumentParser();p.add_argument('vcd',type=Path);p.add_argument('--out',type=Path);a=p.parse_args();out=a.out or a.vcd.with_suffix('');out.mkdir(parents=True,exist_ok=True)
metrics.CHANNELS=['AO_ID0','AO_ID1','AO_ID2','KERNEL_TICK_BODY','EVENT','REACT','LONG_TASK','UART_TX'];sig,res=metrics.read_vcd(a.vcd)
# Accept old named captures as well as D0..D7 and the current fixture labels.
for old,new in {'AO_BIT0':'AO_ID0','AO_BIT1':'AO_ID1','AO_BIT2':'AO_ID2','TICK':'KERNEL_TICK_BODY','FLASH':'LONG_TASK'}.items():
 if new not in sig and old in sig:sig[new]=sig[old]
assert all(x in sig for x in metrics.CHANNELS)
changes={}
for b in range(3):
 for t,v in sig['AO_ID'+str(b)]:changes.setdefault(t,{})[b]=v
bits=[0,0,0];last=None;start=0;rows=[];names={0:'IDLE',1:'Logger',2:'Console',3:'Sensor',4:'Controller',5:'Bus'}
for t,v in sorted(changes.items()):
 for b,x in v.items():bits[b]=x
 ao=sum(x<<b for b,x in enumerate(bits))
 if ao!=last:
  if last is not None:rows.append({'start_us':start,'end_us':t,'wall_us':t-start,'ao_id':last,'ao':names.get(last,'UNKNOWN')})
  start=t;last=ao
with (out/'ao-intervals.csv').open('w',newline='') as f:w=csv.DictWriter(f,fieldnames=['start_us','end_us','wall_us','ao_id','ao']);w.writeheader();w.writerows(rows)
(out/'uart.log').write_text(bytes(b for _,b in metrics.decode_uart(sig['UART_TX'])).decode('ascii',errors='replace'))
(out/'trace.json').write_text(json.dumps({'result':'MEASURED_AO_WALL_INTERVALS' if rows else 'UNUSABLE_FLAT_AO_ID', 'source':str(a.vcd),'source_sha256':hashlib.sha256(a.vcd.read_bytes()).hexdigest(),'resolution_us':res,'closed_intervals':len(rows),'timing_scope':'selected AO wall intervals, includes IRQ and switch tails','open_final_interval_excluded':True},indent=2)+'\n')
if not rows:raise SystemExit('No observable AO-ID level changes; inspect the GPIO capture before interpreting task time.')
print('Closed wall intervals',len(rows))
