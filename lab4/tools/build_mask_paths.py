"""Build a separate STM32 architectural diagnostic; normal firmware is untouched."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--cross',default='arm-none-eabi-')
args=parser.parse_args()
out=ROOT/'diagnostics/mask-paths';out.mkdir(parents=True,exist_ok=True)
sources=['tests/mcu/mask_paths.c','firmware/Core/Src/system_stm32c0xx.c',
         'firmware/startup_stm32c031xx.s']
hal='firmware/Drivers/STM32C0xx_HAL_Driver/'
sources += [hal+'Src/stm32c0xx_'+name+'.c' for name in
            ['hal','hal_cortex','hal_rcc','hal_rcc_ex','hal_flash']]
digest=hashlib.sha256()
identity_inputs=sources+['firmware/STM32C031C6Tx_FLASH.ld',
    'firmware/Core/Inc/stm32c0xx_hal_conf.h','tools/build_mask_paths.py']
identity_inputs += [p.relative_to(ROOT).as_posix() for p in sorted((ROOT/'firmware/Drivers').rglob('*.h'))]
for name in identity_inputs:
    digest.update(name.encode()+b'\0'+(ROOT/name).read_bytes())
bid='paths-'+digest.hexdigest()[:12]
command=[args.cross+'gcc','-mcpu=cortex-m0plus','-mthumb','-std=c11','-Os','-g',
         '-ffunction-sections','-fdata-sections','-Wall','-Wextra','-Werror',
         '-DSTM32C031xx','-DUSE_HAL_DRIVER','-DPROBE_BUILD_ID="'+bid+'"',
         '-Ifirmware/Core/Inc','-I'+hal+'Inc','-Ifirmware/Drivers/CMSIS/Include',
         '-Ifirmware/Drivers/CMSIS/Device/ST/STM32C0xx/Include',*sources,
         '--specs=nano.specs','--specs=nosys.specs','-Tfirmware/STM32C031C6Tx_FLASH.ld',
         '-Wl,--gc-sections,--print-memory-usage,-Map,'+str(out/'firmware.map'),
         '-o',str(out/'firmware.elf')]
run=subprocess.run(command,cwd=ROOT,capture_output=True,text=True)
(out/'build.log').write_text(run.stdout+run.stderr)
if run.returncode:
    print(run.stdout+run.stderr);raise SystemExit(run.returncode)
for suffix,fmt in [('hex','ihex'),('bin','binary')]:
    subprocess.run([args.cross+'objcopy','-O',fmt,str(out/'firmware.elf'),str(out/('firmware.'+suffix))],check=True)
hashes={name:hashlib.sha256((out/name).read_bytes()).hexdigest()
        for name in ['firmware.elf','firmware.hex','firmware.bin','firmware.map']}
info={'build_id':bid,'kernel':'NONE','purpose':'PRIMASK/NVIC architecture only, not Lab4 baseline PASS',
      'protocol':'paths-v1','expected_path_cases':48,'expected_gate_cases':8,'expected_guard_cases':2,'sha256':hashes,'within_real_linker_limits':True}
(out/'identity.json').write_text(json.dumps(info,indent=2)+'\n')
manifest=json.loads((ROOT/'build/variants.json').read_text())
manifest['variants']['mask-paths']={**info,'flags':'standalone no kernel',
                                   'directory':'diagnostics/mask-paths'}
(ROOT/'build/variants.json').write_text(json.dumps(manifest,indent=2)+'\n')
with (out/'disassembly.asm').open('w') as listing:
    subprocess.run([args.cross+'objdump','-d',str(out/'firmware.elf')],stdout=listing,check=True)
print(run.stdout)
print(json.dumps(info))
