"""Make a traceable comparison from actual CI logs, never from HOST test data."""
from pathlib import Path
import argparse
import csv
import hashlib
import json
import re
import sys
from analyze_metrics import parse_reports

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('input',type=Path)
parser.add_argument('--out',type=Path,default=Path('docs/metrics/comparison'))
args=parser.parse_args();args.out.mkdir(parents=True,exist_ok=True)
records=[];tasks=[];diagnostics=[]
def decode(path):
    b=path.read_bytes()
    return b.decode('utf-16' if b[:2] in (b'\xff\xfe',b'\xfe\xff') else 'utf-8-sig',errors='replace')
def fields(line):
    return dict(re.findall(r'([A-Za-z_]+)=([^ ]+)',line))
for path in sorted(args.input.rglob('*.log')):
    if path.name.endswith('.cli.log'):continue
    text=decode(path)
    if 'HOST_LOGIC' in text or 'HOST_MODEL' in text:continue
    normalized=re.sub(r'(?m)^> ','',text)
    meta_path=path.with_suffix('.json')
    meta=json.loads(meta_path.read_text(encoding='utf-8-sig')) if meta_path.exists() else {}
    role=meta.get('role') or ('lab3-control' if path.name.startswith('lab3-control-') else 'unidentified')
    case=meta.get('case',path.stem)
    digest=hashlib.sha256(path.read_bytes()).hexdigest()
    for index,r in enumerate(parse_reports(normalized)):
        r={k:v for k,v in r.items() if k!='lines'}
        records.append({'source':str(path),'sha256':digest,'report_index':index,'role':role,'case':case,
            'capture_complete':meta.get('exit_code')==0 and path.with_suffix('.vcd').is_file(),
            'calendar_day':meta.get('calendar_day'),'kind':meta.get('kind'),'metadata':meta,'report':r})
    for line in normalized.splitlines():
        task_row=re.search(r'\bTASK name=[^\r\n]+',line)
        if task_row:tasks.append({'source':str(path),'role':role,'case':case,**fields(task_row.group())})
        elif line.startswith(('PI ','QUEUE_TEST ','STARVATION ','OS_STAT ','OS_STARTUP ','HEAP ','OS_COUNTS ','FATAL ','OVERFLOW_UNCHECKED')):
            diagnostics.append({'source':str(path),'role':role,'case':case,'line':line})

metric_rows=[]
metrics={
 'imu_max_us':lambda r:r['stats']['imu']['max_us'],
 'imu_jitter_abs_max_us':lambda r:max(abs(r['jitter']['imu']['min_us']),abs(r['jitter']['imu']['max_us'])),
 'imu_missed':lambda r:r['jitter']['imu']['missed'],
 'imu_effective_hz':lambda r:r['stats']['imu']['n']*1000000/int(r['window_us']),
 'probe_max_us':lambda r:r['stats']['probe_latency']['max_us'],
 'command_latency_max_us':lambda r:r['stats']['command_latency']['max_us'],
 'storage_max_us':lambda r:r['stats']['storage']['max_us'],
 'rx_dropped':lambda r:r['counts']['rx_dropped'],
 'cpu_busy_permille':lambda r:r['load']['permille'],
 'diagnostic_first_imu_us':lambda r:r['startup']['first_imu_us'],
}
for case in sorted({r['case'] for r in records}):
    candidates=[r for r in records if r['case']==case and r['capture_complete'] and r['kind']=='baseline-60s' and int(r['report'].get('window_us',0))>=59_000_000]
    pairs={role:[r for r in candidates if r['role']==role] for role in ['lab3-control','freertos']}
    if not all(len(v)==1 for v in pairs.values()):continue
    left=pairs['lab3-control'][0];right=pairs['freertos'][0]
    same_day=bool(left['calendar_day'] and left['calendar_day']==right['calendar_day'])
    for name,fn in metrics.items():
        a=fn(left['report']);b=fn(right['report'])
        # A maximum with n=0 is undefined, even if the legacy wire format says 0.
        if name=='command_latency_max_us' and (not left['report']['stats']['command_latency']['n'] or not right['report']['stats']['command_latency']['n']):continue
        if name=='probe_max_us' and (not left['report']['stats']['probe_latency']['n'] or not right['report']['stats']['probe_latency']['n']):continue
        if name=='storage_max_us' and (not left['report']['stats']['storage']['n'] or not right['report']['stats']['storage']['n']):continue
        metric_rows.append({'case':case,'metric':name,'lab3':a,'freertos':b,'delta':b-a,
            'delta_pct':(b-a)*100/a if a else None,'same_calendar_day':same_day,
            'same_cli_version':left['metadata'].get('cli_version')==right['metadata'].get('cli_version'),
            'same_api_version':bool(left['metadata'].get('simulation_api') and left['metadata'].get('simulation_api')==right['metadata'].get('simulation_api')),
            'source_lab3':left['source'],'source_freertos':right['source']})

with (args.out/'comparison.csv').open('w',encoding='utf-8-sig',newline='') as f:
    keys=['case','metric','lab3','freertos','delta','delta_pct','same_calendar_day','same_cli_version','same_api_version','source_lab3','source_freertos']
    w=csv.DictWriter(f,fieldnames=keys);w.writeheader();w.writerows(metric_rows)
(args.out/'reports.json').write_text(json.dumps(records,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(args.out/'rtos-tasks.json').write_text(json.dumps(tasks,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
(args.out/'os-experiments.json').write_text(json.dumps(diagnostics,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
summary={'actual_reports':len(records),'comparison_rows':len(metric_rows),'task_snapshots_rows':len(tasks),
 'complete_capture_reports':sum(r['capture_complete'] for r in records),
 'source_hashes_included':True,'host_results_excluded':True,
 'warning':'runtime_us/TASK percentages are cumulative kernel counters; compare documented snapshot intervals. STAT wall times include preemption. Native LOOP metrics are not applicable.',
 'remaining_checks':'Validate VCD completeness, GPIO pairing, stimulus counts, chronological event CRC, TX drop counters and PRD maxima before final verdict.'}
(args.out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
print(json.dumps(summary))
