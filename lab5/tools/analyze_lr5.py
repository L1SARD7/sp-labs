"""Compare complete Wokwi reports; partial and host logs never supply MCU data."""
from pathlib import Path
import argparse,json,re,csv,hashlib
from analyze_metrics import parse_reports

def final_report(raw,scenario,minimum=59900000):
 if any(x in raw for x in ['HOST_LOGIC','HOST_MODEL','HOST_MOCK']):raise ValueError('Host log is not MCU measurement')
 rows=[x for x in parse_reports(raw) if x.get('scenario')==scenario and int(x.get('window_us',0))>=minimum]
 if not rows:raise ValueError('No full-duration '+scenario+' REPORT')
 return rows[-1]
def measured(s):return s.get('max_us') if s.get('n',0)>0 else None
def extract(r):
 s=r['stats'];j=r['jitter'].get('imu',{});c=r.get('counts',{})
 return {'probe_max_us':measured(s.get('probe_latency',{})),'imu_abs_jitter_max_us':max(abs(j['min_us']),abs(j['max_us'])) if j.get('n') else None,'imu_missed':j.get('missed'),'imu_samples':s.get('imu',{}).get('n'),'command_max_us':measured(s.get('command_latency',{})),'rx_dropped':c.get('rx_dropped'),'rx_ore':c.get('rx_ore'),'save_max_us':measured(s.get('storage',{})),'saves':c.get('saves'),'busy_permille':r.get('load',{}).get('permille'),'first_imu_us':r.get('startup',{}).get('first_imu_us') or None}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('results',type=Path);p.add_argument('--out',type=Path);a=p.parse_args();out=a.out or a.results/'analysis';out.mkdir(parents=True,exist_ok=True);rows=[];rejected=[]
 for f in a.results.rglob('*.json'):
  if out in f.parents:continue
  try:m=json.loads(f.read_text(encoding='utf-8-sig'))
  except (ValueError,UnicodeError):continue
  if m.get('domain')!='Wokwi' or m.get('validation')!='PASS':continue
  match=re.fullmatch('baseline-s([123])',m.get('case',''))
  if not match:continue
  log=f.with_suffix('.log')
  try:
   raw=log.read_text(encoding='utf-8-sig');r=final_report(raw,'S'+match[1]);assert r['build']==m['expected_build']
   rows.append({'role':m['role'],'scenario':r['scenario'],'build':r['build'],'date':m.get('started_local','')[:10],'api':m.get('api'),'window_us':int(r['window_us']),'source':str(log),'sha256':hashlib.sha256(log.read_bytes()).hexdigest(),**extract(r)})
  except (OSError,ValueError,KeyError,AssertionError) as e:rejected.append({'source':str(log),'reason':str(e)})
 groups=[]
 for s in ['S1','S2','S3']:
  g=[x for x in rows if x['scenario']==s];eligible=len(g)==3 and {x['role'] for x in g}=={'lab3','lab4','qp'} and len({x['date'] for x in g})==1 and len({x['api'] for x in g})==1 and all(x['api'] for x in g)
  groups.append({'scenario':s,'same_day_api_three_way':bool(eligible)})
 (out/'comparison.json').write_text(json.dumps({'domain':'Wokwi','rows':rows,'groups':groups,'rejected':rejected},ensure_ascii=False,indent=2)+'\n')
 with (out/'comparison.csv').open('w',newline='',encoding='utf-8-sig') as f:
  if rows:w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
  else:f.write('role,scenario,build,source\n')
 lines=['# Фактичні результати ЛР5','','n=0 позначає відсутність виміру, не нульову затримку.','','| Scenario | Role | Build | Missed | Max abs jitter, мкс | Probe max, мкс | Command max, мкс | LOAD, ‰ |','|---|---|---|---:|---:|---:|---:|---:|']
 for row in rows:lines.append('| '+' | '.join('—' if row.get(k) is None else str(row[k]) for k in ['scenario','role','build','imu_missed','imu_abs_jitter_max_us','probe_max_us','command_max_us','busy_permille'])+' |')
 if not rows:lines+=['','Нових повних baseline REPORT не знайдено.']
 lines+=['','GPIO/VCD, фізичні стимули, журнал, Flash та вимоги PRD перевіряються додатково.']
 (out/'comparison.md').write_text('\n'.join(lines)+'\n');print('Full reports',len(rows),'rejected',len(rejected))
if __name__=='__main__':main()
