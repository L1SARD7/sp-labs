[CmdletBinding()]
param([string]$Case='Smoke',[string]$CliPath='')
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$Root=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$Definitions=Get-Content -LiteralPath (Join-Path $Root 'tests/lr5/cases.json') -Raw | ConvertFrom-Json
$Manifest=Get-Content -LiteralPath (Join-Path $Root 'build/lr5-variants.json') -Raw | ConvertFrom-Json
$References=Get-Content -LiteralPath (Join-Path $Root 'build/reference-images.json') -Raw | ConvertFrom-Json
$Jobs=New-Object System.Collections.ArrayList
function Add-Case([string]$Name,[string]$Role='qp') {
 if(-not $Definitions.PSObject.Properties[$Name]) {throw "Unknown case: $Name"}
 [void]$Jobs.Add([pscustomobject]@{Name=$Name;Role=$Role})
}
switch($Case.ToLowerInvariant()) {
 'list' {$Definitions | Format-List;return}
 'smoke' {Add-Case 'smoke'}
 'checks' {Add-Case 'smoke';Add-Case 'baseline-s2';Add-Case 'baseline-s3'}
 'baseline' {1..3 | ForEach-Object {Add-Case "baseline-s$_"}}
 'comparebaseline' {foreach($n in 1..3) {foreach($r in @('lab3','lab4','qp')) {Add-Case "baseline-s$n" $r}}}
 'compares3' {foreach($r in @('lab3','lab4','qp')) {Add-Case 'baseline-s3' $r}}
 'impacts' {Add-Case 'impact-s1';Add-Case 'impact-s3'}
 'compareimpacts' {foreach($n in @('impact-s1','impact-s3')) {foreach($r in @('lab3','lab4','qp')) {Add-Case $n $r}}}
 'faults' {Add-Case 'sda-fault';Add-Case 'scl-fault';Add-Case 'startup-bus'}
 'comparefaults' {foreach($n in @('sda-fault','scl-fault','startup-bus')) {foreach($r in @('lab3','lab4','qp')) {Add-Case $n $r}}}
 'frequency' {foreach($n in @(20,10,5,2,1)) {Add-Case "frequency-$n"}}
 'comparefrequency' {foreach($n in @(20,10,5,2,1)) {foreach($r in @('lab3','lab4','qp')) {Add-Case "frequency-$n" $r}}}
 'comparesoak' {foreach($r in @('lab3','lab4','qp')) {Add-Case 'soak' $r}}
 'experiments' {foreach($n in @('owner','mutex','logger-block','bus-block','chunks','long-rtc','controller-chunks','controller-rtc','queue-strict','queue-margin','pool-strict','pool-margin','starve','stack','late')) {Add-Case $n}}
 default {Add-Case $Case.ToLowerInvariant()}
}
if(-not $CliPath) {
 foreach($p in @('wokwi-cli-win-x64.exe','../lab4/wokwi-cli-win-x64.exe','../lab3/lab3_7_final/wokwi-cli-win-x64.exe')) {
  $Candidate=Join-Path $Root $p
  if(Test-Path -LiteralPath $Candidate -PathType Leaf) {$CliPath=$Candidate;break}
 }
 if(-not $CliPath) {$Command=Get-Command 'wokwi-cli' -ErrorAction SilentlyContinue;if($Command) {$CliPath=$Command.Source}}
}
if(-not $CliPath) {throw 'Copy wokwi-cli-win-x64.exe beside wokwi.toml or pass -CliPath.'}
$CliPath=(Resolve-Path -LiteralPath $CliPath).Path
if([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) {
 $Secret=Read-Host 'Paste Wokwi CI token (hidden)' -AsSecureString
 $env:WOKWI_CLI_TOKEN=([Net.NetworkCredential]::new('',$Secret)).Password.Trim()
}
if([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) {throw 'No token entered.'}
$RunId=Get-Date -Format 'yyyyMMdd-HHmmss'
$Results=Join-Path $Root ('results/'+$RunId)
[void](New-Item -ItemType Directory -Force -Path $Results)
$Utf8=New-Object Text.UTF8Encoding($false)
Write-Host "RESULTS_DIR=$Results"
try {foreach($Job in $Jobs) {
 $D=$Definitions.PSObject.Properties[$Job.Name].Value
 if($Job.Role -eq 'lab3') {$V=$References.lab3}
 elseif($Job.Role -eq 'lab4') {$V=$References.lab4}
 else {$V=$Manifest.variants.PSObject.Properties[$D.variant].Value}
 $Image=$V.directory;$Expected=$V.build_id
 $Prefix=$Job.Role+'-'+$Job.Name;$Scenario=$D.scenario
 $RoleScenario=$D.PSObject.Properties[$Job.Role+'_scenario'];if($RoleScenario) {$Scenario=$RoleScenario.Value}
 $Serial=Join-Path $Results ($Prefix+'.log');$Vcd=Join-Path $Results ($Prefix+'.vcd');$Console=Join-Path $Results ($Prefix+'.cli.log')
 $Work=Join-Path $Results ('work-'+$Prefix);[void](New-Item -ItemType Directory -Force -Path $Work)
 $Firmware=(Join-Path $Root ($Image+'/firmware.hex')).Replace('\','/');$Elf=(Join-Path $Root ($Image+'/firmware.elf')).Replace('\','/')
 if((Get-FileHash -LiteralPath $Firmware -Algorithm SHA256).Hash.ToLowerInvariant() -ne $V.hex_sha256) {throw 'HEX differs from build manifest.'}
 $ChipRoot=(Join-Path $Root 'chips').Replace('\','/')
 $Config="[wokwi]`nversion = 1`nfirmware = `"$Firmware`"`nelf = `"$Elf`"`n"
 foreach($Chip in @('w25q64','lab3-source-v5')) {$Config+="`n[[chip]]`nname = `"$Chip`"`nbinary = `"$ChipRoot/$Chip.chip.wasm`"`n"}
 $ExtraChips=$D.PSObject.Properties['extra_chips']
 if($ExtraChips) {foreach($Chip in $ExtraChips.Value) {
  $Binary=(Join-Path $Root $Chip.binary).Replace('\','/')
  if(-not (Test-Path -LiteralPath $Binary -PathType Leaf)) {throw ('Missing fixture chip: '+$Chip.binary)}
  if(-not (Test-Path -LiteralPath ([IO.Path]::ChangeExtension($Binary,'.json')) -PathType Leaf)) {throw ('Missing fixture chip definition: '+$Chip.binary)}
  $Config+="`n[[chip]]`nname = `"$($Chip.name)`"`nbinary = `"$Binary`"`n"
 }}
 [IO.File]::WriteAllText((Join-Path $Work 'wokwi.toml'),$Config,$Utf8)
 $Metadata=[ordered]@{role=$Job.Role;case=$Job.Name;kind=$D.kind;expected_build=$Expected;started_local=(Get-Date).ToString('o');domain='Wokwi';cpu_hz=48000000;uart_baud=115200;hex_sha256=$V.hex_sha256;elf_sha256=$V.elf_sha256;diagram=$D.diagram;scenario=$Scenario;product_baseline=($D.kind -eq 'baseline')}
 $Arguments=@('.','--diagram-file',(Join-Path $Root $D.diagram),'--scenario',(Join-Path $Root $Scenario),'--timeout',[string]$D.timeout_ms,'--serial-log-file',$Serial,'--vcd-file',$Vcd)
 if(-not $D.expected_fatal) {$Arguments+=@('--fail-text','END_FATAL')}
 $Start=New-Object Diagnostics.ProcessStartInfo
 $Start.FileName=$CliPath;$Start.WorkingDirectory=$Work;$Start.UseShellExecute=$false;$Start.RedirectStandardOutput=$true;$Start.RedirectStandardError=$true;$Start.StandardOutputEncoding=$Utf8;$Start.StandardErrorEncoding=$Utf8
 $Start.Arguments=($Arguments | ForEach-Object {'"'+([string]$_).Replace('"','\"')+'"'}) -join ' '
 Write-Host "RUN $Prefix"
 $Process=New-Object Diagnostics.Process;$Process.StartInfo=$Start;[void]$Process.Start()
 $Stdout=$Process.StandardOutput.ReadToEndAsync();$Stderr=$Process.StandardError.ReadToEndAsync();$Elapsed=[Diagnostics.Stopwatch]::StartNew();$NextUpdate=5
 while(-not $Process.WaitForExit(1000)) {if($Elapsed.Elapsed.TotalSeconds -ge $NextUpdate) {Write-Host ("RUNNING {0} wall_seconds={1}" -f $Prefix,[int]$Elapsed.Elapsed.TotalSeconds);$NextUpdate+=5}}
 $Text=$Stdout.Result+"`n"+$Stderr.Result;[IO.File]::WriteAllText($Console,$Text,$Utf8);Write-Host $Text
 $Metadata['exit_code']=$Process.ExitCode;$Metadata['finished_local']=(Get-Date).ToString('o')
 if($Text -match 'Connected to Wokwi Simulation API\s+(\S+)') {$Metadata['api']=$Matches[1]}
 if($Text -match 'Wokwi CLI v([^\r\n]+)') {$Metadata['cli_version']=$Matches[1].Trim()}
 $Raw='';if(Test-Path -LiteralPath $Serial) {$Raw=[IO.File]::ReadAllText($Serial)}
 $Missing=New-Object System.Collections.ArrayList
 if($Process.ExitCode -ne 0) {[void]$Missing.Add('CLI exit code '+$Process.ExitCode)}
 if($Raw -notmatch [regex]::Escape('build='+$Expected)) {[void]$Missing.Add('Expected firmware build')}
 foreach($Pattern in $D.require) {if($Raw -notmatch $Pattern) {[void]$Missing.Add($Pattern)}}
 if($Job.Name -eq 'power-cut') {
  $Boots=[regex]::Matches($Raw,'BOOT lab=5')
  if($Boots.Count -lt 2) {[void]$Missing.Add('MCU restart not observed')}
  else {
   $AfterReset=$Raw.Substring($Boots[$Boots.Count-1].Index)
   foreach($Pattern in @('CONSOLE_READY','CMD received="verify"','SAVED status=OK generation=1 records=1')) {
    if($AfterReset -notmatch [regex]::Escape($Pattern)) {[void]$Missing.Add('After final BOOT: '+$Pattern)}
   }
  }
  if($Raw -match 'FATAL') {[void]$Missing.Add('Unexpected fatal during reset/recovery')}
 }
 if($D.expected_fatal -and $Raw -notmatch $D.expected_fatal) {[void]$Missing.Add('Expected diagnostic fatal')}
 if($Job.Name -eq 'smoke') {
  foreach($Command in @('auto off','period 20','status','save','verify','os bench','tasks','stats','qstat')) {
   $Pattern=[regex]::Escape('CMD received="'+$Command+'"')
   if(([regex]::Matches($Raw,$Pattern)).Count -ne 1) {[void]$Missing.Add('Exactly one command: '+$Command)}
  }
  if($Raw -match '(?m)^HELP|FATAL|ERROR:') {[void]$Missing.Add('Unexpected HELP/FATAL/ERROR')}
 }
 if($Job.Name -match '^baseline-s[123]$|^tick200-s3$|^frequency-\d+$|^soak$') {
  $ScenarioNumber=if($Job.Name -match '(?:baseline|tick200)-s([123])') {$Matches[1]}elseif($Job.Name -eq 'soak') {'2'}else{'1'}
  $MinimumWindow=if($Job.Name -eq 'soak') {3599000000L}else{59900000L}
  $Reports=[regex]::Matches($Raw,'(?s)REPORT build=\S+ scenario=S'+$ScenarioNumber+' window_us=(\d+)(?:(?!REPORT build=).)*?END_REPORT')
  $Full=@($Reports | Where-Object {[long]$_.Groups[1].Value -ge $MinimumWindow})
  if($Full.Count -ne 1) {[void]$Missing.Add('Exactly one full-duration REPORT')}
  if($Full.Count) {foreach($Sensor in @('imu','ntc','lid')) {if($Full[-1].Value -notmatch ('STAT name='+$Sensor+' n=[1-9]\d*\b')) {[void]$Missing.Add('No progress for '+$Sensor)}}}
  if($Job.Name -match '^(?:baseline|tick200)-s[23]$|^soak$') {
   $ExpectedSaves=if($Job.Name -eq 'soak') {359}elseif($ScenarioNumber -eq '3') {35}else{5}
   $Runs=[regex]::Matches($Raw,'RUN scenario=S'+$ScenarioNumber+' seconds=(?:60|3600) t_us=(\d+)')
   if(-not $Runs.Count) {[void]$Missing.Add('Requested timed RUN marker')}
   else {
    $StartUs=[long]$Runs[$Runs.Count-1].Groups[1].Value
    $SaveRows=@([regex]::Matches($Raw,'SAVE t_us=(\d+) duration_us=(\d+) status=(\S+) generation=(\d+)') | Where-Object {[long]$_.Groups[1].Value -ge $StartUs -and [long]$_.Groups[1].Value -lt ($StartUs+$MinimumWindow+2000000L)})
    if($SaveRows.Count -ne $ExpectedSaves) {[void]$Missing.Add('SAVE count='+$SaveRows.Count+', expected='+$ExpectedSaves)}
    for($I=1;$I -lt $SaveRows.Count;$I++) {if([long]$SaveRows[$I].Groups[4].Value -ne ([long]$SaveRows[$I-1].Groups[4].Value+1)) {[void]$Missing.Add('Nonsequential SAVE generations');break}}
    if($Full.Count -and $Full[-1].Value -notmatch ('COUNTS [^\r\n]*saves='+$ExpectedSaves+'\b')) {[void]$Missing.Add('Completed SAVE counter')}
    $Verifies=[regex]::Matches($Raw,'SAVED status=OK generation=(\d+) records=(\d+)')
    if(-not $Verifies.Count -or -not $SaveRows.Count -or [long]$Verifies[$Verifies.Count-1].Groups[1].Value -le 0 -or [long]$Verifies[$Verifies.Count-1].Groups[1].Value -ne [long]$SaveRows[$SaveRows.Count-1].Groups[4].Value) {[void]$Missing.Add('verify must match last nonzero SAVE generation')}
   }
  }
  if($Raw -match 'SAVE [^\r\n]*status=(?!OK)\S+|FATAL|ERROR busy') {[void]$Missing.Add('Runtime error in baseline')}
 }
 if($RoleScenario) {
  if($Raw -notmatch 'END_TASKS') {[void]$Missing.Add('END_TASKS')}
  if($Job.Role -eq 'qp') {
   if($Raw -notmatch 'END_QSTAT') {[void]$Missing.Add('END_QSTAT')}
   foreach($Ao in 1..5) {if($Raw -notmatch ('OS_STAT name=rtc n=[1-9]\d* [^\r\n]*ao='+$Ao+'\b')) {[void]$Missing.Add('RTC samples for AO '+$Ao)}}
  }
 }
 $Metadata['validation']=if($Missing.Count) {'FAIL'}else{'PASS'};$Metadata['missing']=@($Missing);$Metadata['negative_control']=[bool]$D.expected_fatal
 [IO.File]::WriteAllText((Join-Path $Results ($Prefix+'.json')),($Metadata|ConvertTo-Json -Depth 8),$Utf8)
 if($Missing.Count) {throw ('Case failed: '+$Prefix+'. '+($Missing -join '; '))}
 Write-Host "PASS $Prefix"
}} finally {
 $Zip=$Results+'.zip';Compress-Archive -Path (Join-Path $Results '*') -DestinationPath $Zip -Force;Write-Host "RESULTS_ZIP=$Zip"
}
Write-Host 'DONE'
