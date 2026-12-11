"""Real QP/C + FreeRTOS POSIX; functional models, not MCU timing."""
from pathlib import Path
import subprocess,sys,json,argparse,re
p=argparse.ArgumentParser();p.add_argument("--experiment",type=int,choices=range(14),default=0);p.add_argument("--boot-only",action="store_true");p.add_argument("--slow-save",action="store_true");p.add_argument("--slow-imu",action="store_true");p.add_argument("--status-burst",action="store_true");p.add_argument("--slow-status",action="store_true");p.add_argument("--without-entry-adapter",action="store_true");args=p.parse_args()
status_mode=args.status_burst or args.slow_status
root=Path(__file__).resolve().parents[1];out=root/('build/host-slow-status' if args.slow_status else 'build/host-status-burst' if status_mode else 'build/host-slow-imu' if args.slow_imu else 'build/host-slow-save' if args.slow_save else 'build/host-boot-without-entry' if args.without_entry_adapter else 'build/host-boot' if args.boot_only else 'build/host-xp-'+str(args.experiment) if args.experiment else 'build/host-lr5');out.mkdir(parents=True,exist_ok=True);(out/'validation.json').unlink(missing_ok=True)
k='firmware/Middlewares/FreeRTOS/';p=k+'portable/ThirdParty/GCC/Posix/';q='firmware/Middlewares/qpc/'
flags=['gcc','-std=c11','-O1','-g','-D_GNU_SOURCE','-DLR4_HOST','-DLR5_HOST','-Ifirmware/App','-Ifirmware/BSP','-Ifirmware/Devices','-Ifirmware/Contracts','-I'+k+'include','-I'+p,'-I'+q+'include','-I'+q+'ports/freertos','-Wall','-Wextra','-ffunction-sections','-fdata-sections','-Wl,--gc-sections']
src=[str(f.relative_to(root)) for f in (root/'firmware/App').glob('*.c')]+['tests/host/qp_product.c','firmware/Devices/mpu6050.c','firmware/Devices/ntc.c','firmware/Contracts/transport.c']
if args.experiment:
 flags+=['-DLR5_DIAGNOSTICS','-DLR5_EXPERIMENT='+str(args.experiment)]
 src=['firmware/App/'+n+'.c' for n in ('console','text','performance','journal','protocol')]+['firmware/Experiments/actors.c','firmware/BSP/experiments.c','tests/host/qp_product.c','firmware/Contracts/transport.c']
src+=[k+n+'.c' for n in ('tasks','queue','list')]+[p+'port.c',p+'utils/wait_for_event.c']
src+=[q+'src/qf/'+n+'.c' for n in ('qep_hsm','qep_msm','qf_act','qf_defer','qf_dyn','qf_mem','qf_ps','qf_qact','qf_qeq','qf_qmact','qf_time')]+[q+'ports/freertos/qf_port.c']
# Compile only the upstream QP port with the same BSP entry alias as ARM.
port=q+'ports/freertos/qf_port.c';src.remove(port)
if args.boot_only:flags+=['-DLR5_BOOT_TEST']
if args.slow_save:flags+=['-DLR5_SLOW_SAVE_TEST']
if status_mode:flags+=['-DLR5_STATUS_BURST_TEST']
if args.slow_status:flags+=['-DLR5_SLOW_STATUS_TEST','-Wl,--wrap=text_start']
if args.slow_imu:flags+=['-DLR5_SLOW_IMU_TEST','-Wl,--wrap=ntc_convert']
entry_flags=[] if args.without_entry_adapter else ['-DxTaskCreateStatic=bsp_qp_create_static']
r=subprocess.run(flags+entry_flags+['-c',port,'-o',str(out/'qf-port.o')],cwd=root,capture_output=True,text=True)
if r.returncode:print(r.stderr);sys.exit(r.returncode)
src+=['firmware/BSP/qp_task_entry.c','firmware/BSP/status_inbox.c',str(out/'qf-port.o')]
r=subprocess.run(flags+src+['-Wl,--wrap=xQueueReceive','-Wl,--wrap=app_post','-Wl,--wrap=crc32_update','-pthread','-o',str(out/'qp-product')],cwd=root,capture_output=True,text=True);(out/'build.log').write_text(r.stdout+r.stderr)
if r.returncode:print(r.stderr[-6000:]);sys.exit(r.returncode)
r=subprocess.run([str(out/'qp-product')],cwd=root,capture_output=True,text=True,timeout=25);(out/'product.log').write_text(r.stdout+r.stderr);print(r.stdout[-1800:]+r.stderr[-1200:])
cadence=re.search(r'HOST_CADENCE samples=(\d+) max_gap_us=(\d+)',r.stdout)
burst=re.search(r'HOST_STATUS_BURST PASS accepted=(\d+) receipts=(\d+) responses=(\d+) pending=(\d+) verify=(\d+) report_commands=(\d+)',r.stdout)
cancel=re.search(r'HOST_CANCEL active=(\d+) deferred=(\d+) tail_shift_ms=(\d+)',r.stdout)
crc=re.search(r'HOST_CRC parts=(\d+) max_part=(\d+) slow_samples=(\d+)',r.stdout)
preempt=re.search(r'HOST_STATUS_PREEMPT native_priority=(\d+) delay_us=(\d+) sensor_starts=(\d+)',r.stdout+r.stderr)
if args.without_entry_adapter:
 assert r.returncode==3 and 'FATAL boot_not_released 1' in r.stderr,(r.returncode,r.stderr)
elif args.experiment in (9,11):
 expected='qf_port 630' if args.experiment==9 else 'qf_dyn 630'
 assert r.returncode==3 and expected in r.stderr,(r.returncode,r.stderr)
elif r.returncode:sys.exit(r.returncode)
else:assert ('HOST_STATUS_BURST PASS' if status_mode else 'HOST_BOOTSTRAP PASS' if args.boot_only else 'HOST_QPC_EXPERIMENT PASS' if args.experiment else 'HOST_QPC_PRODUCT PASS') in r.stdout

if not args.experiment and not args.boot_only and not args.without_entry_adapter:
 cmd=[f for f in flags if not f.startswith('-Wl,--wrap=')]+['tests/host/snapshot_atomic.c','firmware/App/protocol.c','firmware/App/journal.c','-o',str(out/'snapshot-atomic')]
 subprocess.run(cmd,cwd=root,check=True,capture_output=True)
 r=subprocess.run([str(out/'snapshot-atomic')],cwd=root,check=True,capture_output=True,text=True)
 (out/'snapshot.log').write_text(r.stdout);print(r.stdout)
 cmd=[f for f in flags if not f.startswith('-Wl,--wrap=')]+['tests/host/timer_deadline.c','firmware/App/protocol.c','-o',str(out/'timer-deadline')]
 subprocess.run(cmd,cwd=root,check=True,capture_output=True)
 r=subprocess.run([str(out/'timer-deadline')],cwd=root,check=True,capture_output=True,text=True)
 (out/'deadline.log').write_text(r.stdout);print(r.stdout)
(out/'validation.json').write_text(json.dumps({'result':'PASS','domain':'HOST_LOGIC_NOT_MCU','kernel':'FreeRTOS V11.1.0 POSIX','framework':'QP/C 8.1.6 FreeRTOS port','mcu_timings_or_stacks':False,'uart_model':'115200 paced FromISR completion; source buffer unchanged until TC','bootstrap_model':'tick gated until BSP task entry; queue wait requires release','entry_adapter_enabled':not args.without_entry_adapter,'crc_chunks':dict(zip(('parts','max_part','samples_during_100ms_delay'),map(int,crc.groups()))) if crc else None,'cancellation':dict(zip(('active','deferred','tail_shift_ms'),map(int,cancel.groups()))) if cancel else None,'controller_preemption':dict(zip(('native_priority','delay_us','sensor_starts'),map(int,preempt.groups()))) if preempt else None,'status_burst':dict(zip(('accepted','receipts','responses','pending','verify','report_commands'),map(int,burst.groups()))) if burst else None,'slow_save':args.slow_save,'slow_imu':args.slow_imu,'cadence':{'samples':int(cadence[1]),'max_gap_us':int(cadence[2]),'observation_window_us':[1000000,5800000],'minimum_samples':90,'maximum_gap_us':150000} if cadence else None,'test':'slow-status' if args.slow_status else 'status-burst' if status_mode else 'negative_boot' if args.without_entry_adapter else 'boot' if args.boot_only else 'experiment-'+str(args.experiment) if args.experiment else 'product'},indent=2))
