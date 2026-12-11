[CmdletBinding()]
param(
    [string]$Case = "Smoke",
    [string]$CliPath = ""
)
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$ProjectRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot ".."))
$Definitions = Get-Content -LiteralPath (Join-Path $ProjectRoot "tests/cases.json") -Raw | ConvertFrom-Json
$Variants = Get-Content -LiteralPath (Join-Path $ProjectRoot "build/variants.json") -Raw | ConvertFrom-Json
$Utf8 = New-Object System.Text.UTF8Encoding($false)
$Jobs = New-Object System.Collections.ArrayList

function Add-Job([string]$Name, [string]$Role = "freertos") {
    if ($null -eq $Definitions.PSObject.Properties[$Name]) { throw "Unknown case: $Name" }
    [void]$Jobs.Add([pscustomobject]@{Name=$Name;Role=$Role})
}
function Add-Pair([string]$Name) { Add-Job $Name "lab3-control"; Add-Job $Name "freertos" }

switch ($Case.ToLowerInvariant()) {
    "list" { $Definitions | Format-List; return }
    "smoke" { Add-Job "smoke" }
    "mask-probe" { Add-Job "mask-probe" "architecture-probe" }
    "mask-paths" { Add-Job "mask-paths" "architecture-paths" }
    "checks2" { Add-Job "smoke";Add-Job "baseline-s2" }
    "checks3" { Add-Job "smoke";Add-Job "baseline-s2";Add-Job "baseline-s3" }
    "baseline" { 1..3 | ForEach-Object { Add-Job "baseline-s$_" } }
    "comparebaseline" { 1..3 | ForEach-Object { Add-Pair "baseline-s$_" } }
    "compares3" { Add-Pair "baseline-s3" }
    "impacts" { Add-Job "impact-s1"; Add-Job "impact-s3" }
    "compareimpacts" { Add-Pair "impact-s1"; Add-Pair "impact-s3" }
    "faults" { Add-Job "sda-fault";Add-Job "scl-fault";Add-Job "startup-bus" }
    "comparefaults" { Add-Pair "sda-fault";Add-Pair "scl-fault";Add-Pair "startup-bus" }
    "frequency" { 20,10,5,2,1 | ForEach-Object { Add-Job "frequency-$_" } }
    "comparefrequency" { 20,10,5,2,1 | ForEach-Object { Add-Pair "frequency-$_" } }
    "soak" { Add-Job "soak-rtos" }
    "comparesoak" { Add-Job "soak" "lab3-control";Add-Job "soak-rtos" }
    "os" { Add-Job "os-tests";Add-Job "stack-fault";Add-Job "stack-unchecked";Add-Job "heap-fault";Add-Job "tick100-s3" }
    "osfinish" { Add-Job "stack-unchecked";Add-Job "tick100-s3" }
    "comparefull" {
        foreach ($Name in @("baseline-s1","baseline-s2","baseline-s3","impact-s1","impact-s3","ring","sda-fault","scl-fault","startup-bus","frequency-20","frequency-10","frequency-5","frequency-2","frequency-1")) { Add-Pair $Name }
        Add-Job "soak" "lab3-control";Add-Job "soak-rtos"
        foreach ($Name in @("trace","os-tests","stack-fault","stack-unchecked","heap-fault","tick100-s3")) { Add-Job $Name }
    }
    default { Add-Job $Case.ToLowerInvariant() }
}

if (-not $CliPath) {
    $Candidates = @(
        (Join-Path $ProjectRoot "wokwi-cli-win-x64.exe"),
        (Join-Path $ProjectRoot "../lab3_7_final/wokwi-cli-win-x64.exe"),
        (Join-Path $ProjectRoot "../../lab3/lab3_7_final/wokwi-cli-win-x64.exe")
    )
    foreach ($Candidate in $Candidates) { if (Test-Path -LiteralPath $Candidate -PathType Leaf) { $CliPath=$Candidate;break } }
    if (-not $CliPath) {
        $Command=Get-Command "wokwi-cli" -ErrorAction SilentlyContinue
        if ($Command) { $CliPath=$Command.Source }
    }
}
if (-not $CliPath -or -not (Test-Path -LiteralPath $CliPath -PathType Leaf)) {
    throw "Copy wokwi-cli-win-x64.exe next to diagram.json, or pass -CliPath with its full existing path."
}
$CliPath=(Resolve-Path -LiteralPath $CliPath).Path
if ([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) {
    $Secure=Read-Host "Paste Wokwi CI token (hidden)" -AsSecureString
    $env:WOKWI_CLI_TOKEN=([System.Net.NetworkCredential]::new("",$Secure)).Password.Trim()
}
if ([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) { throw "No token entered." }
$CliVersion=((& $CliPath --version) | Out-String).Trim()
$RunId=Get-Date -Format "yyyyMMdd-HHmmss"
$Results=Join-Path $ProjectRoot ("results/"+$RunId)
[void](New-Item -ItemType Directory -Path $Results -Force)
Write-Host ("RESULTS_DIR="+$Results)
Write-Host ("CLI="+$CliVersion)
if ($Case.ToLowerInvariant() -eq "checks2") { Write-Host "CHECK_SEQUENCE=smoke,baseline-s2" }
if ($Case.ToLowerInvariant() -eq "checks3") { Write-Host "CHECK_SEQUENCE=smoke,baseline-s2,baseline-s3" }
if ($Case.ToLowerInvariant() -eq "osfinish") { Write-Host "CHECK_SEQUENCE=stack-unchecked,tick100-s3" }

try {
foreach ($Job in $Jobs) {
    $Definition=$Definitions.PSObject.Properties[$Job.Name].Value
    $WorkingRoot=$ProjectRoot
    $Scenario=$Definition.scenario
    $FirmwareDir="build"
    $ExpectedBuild=$null
    if ($Job.Role -eq "lab3-control") {
        $WorkingRoot=Join-Path $ProjectRoot "baseline/lab3-control"
    } else {
        $Variant=$Variants.variants.PSObject.Properties[$Definition.variant].Value
        $FirmwareDir=$Variant.directory
        $ExpectedBuild=$Variant.build_id
        if ($Definition.PSObject.Properties["rtos_scenario"]) { $Scenario=$Definition.rtos_scenario }
    }
    $Config=Join-Path $WorkingRoot "wokwi.toml"
    $Original=[System.IO.File]::ReadAllBytes($Config)
    $Text=[System.IO.File]::ReadAllText($Config)
    $Text=[regex]::Replace($Text,'(?m)^firmware\s*=.*$',('firmware = "'+$FirmwareDir+'/firmware.hex"'))
    $Text=[regex]::Replace($Text,'(?m)^elf\s*=.*$',('elf = "'+$FirmwareDir+'/firmware.elf"'))
    $Prefix=$Job.Role+"-"+$Job.Name
    $Serial=Join-Path $Results ($Prefix+".log")
    $Vcd=Join-Path $Results ($Prefix+".vcd")
    $Console=Join-Path $Results ($Prefix+".cli.log")
    $Metadata=Join-Path $Results ($Prefix+".json")
    $ScenarioPath=Join-Path $ProjectRoot $Scenario
    $DiagramPath=Join-Path $ProjectRoot $Definition.diagram
    $FirmwarePath=Join-Path $WorkingRoot ($FirmwareDir+"/firmware.bin")
    $Started=Get-Date
    $Meta=[ordered]@{
        role=$Job.Role;case=$Job.Name;variant=$Definition.variant;kind=$Definition.kind
        started_local=$Started.ToString("o");calendar_day=$Started.ToString("yyyy-MM-dd")
        cli_version=$CliVersion;expected_build=$ExpectedBuild;diagram=$Definition.diagram
        scenario=$Scenario;firmware_sha256=(Get-FileHash -LiteralPath $FirmwarePath -Algorithm SHA256).Hash.ToLowerInvariant()
        firmware_hex_sha256=(Get-FileHash -LiteralPath (Join-Path $WorkingRoot ($FirmwareDir+"/firmware.hex")) -Algorithm SHA256).Hash.ToLowerInvariant()
        elf_sha256=(Get-FileHash -LiteralPath (Join-Path $WorkingRoot ($FirmwareDir+"/firmware.elf")) -Algorithm SHA256).Hash.ToLowerInvariant()
        scenario_sha256=(Get-FileHash -LiteralPath $ScenarioPath -Algorithm SHA256).Hash.ToLowerInvariant()
        diagram_sha256=(Get-FileHash -LiteralPath $DiagramPath -Algorithm SHA256).Hash.ToLowerInvariant()
        domain="Wokwi";cpu_hz=48000000;uart_baud=115200
    }
    if ($Job.Role -in @("architecture-probe","architecture-paths")) {
        $Meta["kernel"]="NONE";$Meta["lab4_baseline_pass"]=$false
    }
    Write-Host ("RUN "+$Prefix)
    if ($Job.Name -eq "smoke") { Write-Host "SMOKE_PROTOCOL=paced-v1" }
    if ($Job.Name -eq 'tick100-s3') {
        $Meta['console_input_protocol']='ascii-20ms-between-bytes'
        Write-Host 'TICK100_CONSOLE_PROTOCOL=ascii-20ms-between-bytes'
    }
    try {
        [System.IO.File]::WriteAllText($Config,$Text,$Utf8)
        Push-Location $WorkingRoot
        try {
            $Arguments=@(".","--diagram-file",$DiagramPath,"--scenario",$ScenarioPath,
                "--timeout",[string]$Definition.timeout_ms,"--serial-log-file",$Serial,"--vcd-file",$Vcd)
            if ($Job.Role -eq "freertos" -and $Job.Name -notin @("stack-fault","stack-unchecked","heap-fault")) {
                # Match only after the entire diagnostic row was transmitted.
                $Arguments+=@("--fail-text","END_FATAL")
                $Meta["failure_terminator"]="END_FATAL"
            }
            $OldPreference=$ErrorActionPreference
            try {
                $ErrorActionPreference="Continue"
                & $CliPath @Arguments 2>&1 | Tee-Object -FilePath $Console
                $Code=$LASTEXITCODE
            } finally { $ErrorActionPreference=$OldPreference }
        } finally { Pop-Location }
        $ConsoleText=Get-Content -LiteralPath $Console -Raw
        if ($ConsoleText -match 'Connected to Wokwi Simulation API\s+(\S+)') { $Meta["simulation_api"]=$Matches[1] }
        $Meta["exit_code"]=$Code
        $Meta["finished_local"]=(Get-Date).ToString("o")
        $Meta["serial_log"]=$Serial;$Meta["vcd_file"]=$Vcd
        [System.IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
        if ($Code -ne 0) {
            if ($Job.Role -eq "freertos" -and (Test-Path -LiteralPath $Serial)) {
                $FailedSerial=[IO.File]::ReadAllText($Serial)
                if ($FailedSerial -match '(?m)^(?:> )?FATAL (?:ready|guard) prior=(\d+) now=(\d+)\s*$') {
                    $Prior=[uint32]::Parse($Matches[1])
                    $Current=[uint32]::Parse($Matches[2])
                    if ($Current -ge 0x08000000 -and $Current -lt 0x08008000) {
                        $Meta["assert_failure"]=[ordered]@{return_pc=$Current;last_selector_observation=$Prior}
                        $SitesFile=Join-Path $WorkingRoot ($FirmwareDir+"/assert-sites.json")
                        if (Test-Path -LiteralPath $SitesFile) {
                            $Sites=Get-Content -LiteralPath $SitesFile -Raw | ConvertFrom-Json
                            if ($Sites.elf_sha256 -eq $Meta["elf_sha256"] -and $Sites.build_id -eq $ExpectedBuild) {
                                $Site=$Sites.sites.PSObject.Properties[[string]$Current]
                                if ($null -ne $Site) { $Meta["assert_failure"]["site"]=$Site.Value }
                            }
                        }
                        Write-Host "ASSERT_DIAGNOSTIC=IN_PRIMARY_LOG"
                    } elseif ($Current -gt 65535) {
                        $Meta["guard_failure"]=[ordered]@{observed_raw=$Prior;current_raw=$Current;format="unresolved"}
                        Write-Host "GUARD_DIAGNOSTIC=UNRESOLVED"
                    } else {
                    $Meta["ready_failure"]=[ordered]@{
                        observed_raw=$Prior;current_raw=$Current
                        selection_bitmap=($Prior -band 255)
                        selection_primask=(($Prior -shr 8) -band 1)
                        pendsv_priority_raw=(($Prior -shr 16) -band 255)
                        systick_priority_raw=(($Prior -shr 24) -band 255)
                        current_bitmap=($Current -band 255)
                        selected_priority=(($Current -shr 8) -band 255)
                    }
                    Write-Host "READY_DIAGNOSTIC=IN_PRIMARY_LOG"
                    }
                    [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
                } elseif ($Job.Name -eq "smoke" -and $FailedSerial -match '(?m)^(?:> )?FATAL\s') {
                    $CrashDirectory=Join-Path $Results "assert-state"
                    $Meta["assert_capture_directory"]=$CrashDirectory
                    $Meta["assert_capture_completed"]=$false
                    Write-Host "AUTO_ASSERT_CAPTURE=1"
                    try {
                        & (Join-Path $PSScriptRoot "Capture-LR4-Assert.ps1") -CliPath $CliPath -OutputDirectory $CrashDirectory
                        $CrashMeta=Get-Content -LiteralPath (Join-Path $CrashDirectory "capture.json") -Raw | ConvertFrom-Json
                        $Meta["assert_capture_completed"]=[bool]$CrashMeta.captured
                    } catch {
                        $Meta["assert_capture_error"]=$_.Exception.Message
                        Write-Warning ("Automatic assert capture failed: "+$_.Exception.Message)
                    }
                    [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
                }
            }
            throw "Case failed: $Prefix. Send its .log, .vcd and .cli.log files."
        }
        if ($ExpectedBuild) {
            $SerialText=[System.IO.File]::ReadAllText($Serial)
            if (-not $SerialText.Contains("build="+$ExpectedBuild)) { throw "Unexpected firmware build in $Serial" }
        }
        if ($Job.Name -eq "s3-spi") {
            $SerialText=[IO.File]::ReadAllText($Serial)
            if (-not $SerialText.Contains('RUN scenario=S3 seconds=60') -or
                $SerialText -notmatch 'SAVE t_us=\d+ duration_us=\d+ status=TIMEOUT generation=\d+' -or
                -not (Test-Path -LiteralPath $Vcd)) {
                throw 'S3 SPI diagnostic did not capture the first timeout and VCD.'
            }
            $Meta['diagnostic_capture']='FIRST_SPI_TIMEOUT'
            $Meta['lab4_baseline_pass']=$false
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            Write-Host 'S3_SPI_CAPTURE=COMPLETE'
            Write-Host 'LAB4_BASELINE_PASS=NOT_VALIDATED'
        }
        if ($Job.Name -in @('baseline-s3','tick100-s3')) {
            . (Join-Path $PSScriptRoot 'Read-LR4-S3.ps1')
            $Check=Read-LR4S3 ([IO.File]::ReadAllText($Serial)) ($Job.Role -eq 'freertos')
            $Meta['baseline_s3_storage_validation']=$Check
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if (-not $Check.storage_ok) { throw ('S3 storage checks failed: ' + ($Check.errors -join '; ')) }
            Write-Host 'S3_STORAGE_VALIDATION=PASS'
        }
        if ($Job.Name -eq 'tick100-s3') {
            $SerialText=[IO.File]::ReadAllText($Serial)
            $TickRateOk=$SerialText -match '(?m)^(?:> )?OS_COUNTS [^\r\n]* kernel_tick_hz=100(?:\s|$)'
            $Meta['tick_rate_validation']=if ($TickRateOk) { 'PASS' } else { 'FAIL' }
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if (-not $TickRateOk) { throw '100 Hz diagnostic did not report kernel_tick_hz=100.' }
            Write-Host 'TICK100_VALIDATION=PASS'
        }
        if ($Job.Name -eq 'stack-unchecked') {
            $SerialText=[IO.File]::ReadAllText($Serial)
            $Guard=[regex]::Match($SerialText,'OVERFLOW_UNCHECKED guard_changed_words=(\d+) hook_disabled=1(?:\s|$)')
            $GuardOk=$Guard.Success -and ([uint32]$Guard.Groups[1].Value -gt 0) -and -not $SerialText.Contains('FATAL')
            $Meta['stack_unchecked_validation']=if ($GuardOk) { 'PASS' } else { 'FAIL' }
            if ($Guard.Success) { $Meta['guard_changed_words']=[uint32]$Guard.Groups[1].Value }
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if (-not $GuardOk) { throw 'Unchecked stack test requires a complete row with guard_changed_words>0, hook_disabled=1 and no FATAL.' }
            Write-Host 'STACK_UNCHECKED_VALIDATION=PASS'
        }
        if ($Job.Name -eq "smoke") {
            $SerialText=[System.IO.File]::ReadAllText($Serial)
            $Required=@("SELFTEST mpu=OK ntc=OK lid=CLOSED flash=OK", "CONSOLE_READY",
                "SAVED status=OK generation=1 records=0", "OS_STAT name=notify_dispatch n=50 ",
                "TASK name=event ", "TASK name=sensor ", "TASK name=cmd ",
                "TASK name=storage ", "TASK name=uart_tx ", "TASK name=IDLE ",
                "END_TASKS", "REPORT build=", "END_REPORT")
            foreach ($SmokeCommand in @("auto off","period 20","status","save","verify","os bench","tasks","stats")) {
                $Required+=('CMD received="'+$SmokeCommand+'"')
            }
            $Missing=@($Required | Where-Object { -not $SerialText.Contains($_) })
            foreach ($SmokeCommand in @("auto off","period 20","status","save","verify","os bench","tasks","stats")) {
                $Marker='CMD received="'+$SmokeCommand+'"'
                if ([regex]::Matches($SerialText,[regex]::Escape($Marker)).Count -ne 1) { $Missing+=("Exactly one "+$Marker) }
            }
            foreach ($TaskName in @("event","sensor","cmd","storage","uart_tx","IDLE")) {
                $Marker="TASK name="+$TaskName+" "
                if ([regex]::Matches($SerialText,[regex]::Escape($Marker)).Count -ne 1) { $Missing+=("Exactly one "+$Marker) }
            }
            if ($SerialText -notmatch '(?m)^(?:> )?SAVE [^\r\n]* status=OK generation=1(?:\s|$)') { $Missing+="SAVE status=OK generation=1" }
            if ($SerialText -notmatch '(?m)^(?:> )?STATUS [^\r\n]* mpu=OK ') { $Missing+="STATUS mpu=OK" }
            if ($SerialText -notmatch '(?m)^(?:> )?MEM [^\r\n]* rx_bytes=59(?:\s|$)') { $Missing+="RX byte count=59" }
            if ($SerialText -notmatch '(?m)^COUNTS [^\r\n]* rx_dropped=0 rx_ore=0 ') { $Missing+="UART rx_dropped=0 rx_ore=0" }
            if ($SerialText -notmatch '(?m)^COUNTS [^\r\n]* saves=1(?:\s|$)') { $Missing+="Completed saves=1" }
            if ($SerialText -match '(?m)^(?:> )?FATAL\b') { $Missing+="No FATAL allowed" }
            $Meta["smoke_protocol"]="paced-v1"
            $Meta["smoke_missing_checks"]=$Missing
            $Meta["smoke_validation"]=if ($Missing.Count -eq 0) { "PASS" } else { "FAIL" }
            [System.IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if ($Missing.Count -ne 0) { throw ("Smoke output checks failed: "+($Missing -join "; ")) }
            Write-Host "SMOKE_VALIDATION=PASS"
        }
        if ($Job.Role -eq "freertos" -and $Job.Name -eq "baseline-s2") {
            $SerialText=[System.IO.File]::ReadAllText($Serial)
            $Missing=@()
            foreach ($Marker in @("END_REPORT","DONE suite_finished=1","SAVED status=OK generation=5 records=0","STAT name=storage n=5 ","END_TASKS")) {
                if (-not $SerialText.Contains($Marker)) { $Missing+=$Marker }
            }
            $ReportMatch=[regex]::Match($SerialText,'(?m)^(?:> )?REPORT build=\S+ scenario=S2 window_us=(\d+) imu_period_us=20000')
            if (-not $ReportMatch.Success -or [long]$ReportMatch.Groups[1].Value -lt 59000000) { $Missing+="Full 60s S2 report" }
            if ($SerialText -notmatch '(?m)^STAT name=lid n=[1-9][0-9]* ') { $Missing+="Lid polling made progress (n>0)" }
            if ($SerialText -notmatch '(?m)^COUNTS [^\r\n]* rx_dropped=0 rx_ore=0 [^\r\n]* saves=5(?:\s|$)') { $Missing+="COUNTS UART=0/0 saves=5" }
            foreach ($TaskName in @("event","sensor","cmd","storage","uart_tx","IDLE")) {
                $Marker="TASK name="+$TaskName+" "
                if ([regex]::Matches($SerialText,[regex]::Escape($Marker)).Count -ne 1) { $Missing+=("Exactly one "+$Marker) }
            }
            if ($SerialText -match '(?m)^(?:> )?FATAL\b') { $Missing+="No FATAL allowed" }
            $Meta["baseline_s2_missing_checks"]=$Missing
            $Meta["baseline_s2_validation"]=if ($Missing.Count -eq 0) { "PASS" } else { "FAIL" }
            [System.IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if ($Missing.Count -ne 0) { throw ("S2 checks failed: "+($Missing -join "; ")) }
            Write-Host "BASELINE_S2_VALIDATION=PASS"
        }
        if ($Job.Role -eq "architecture-paths") {
            . (Join-Path $PSScriptRoot "Read-LR4-MaskPaths.ps1")
            $Capture=Read-LR4MaskPaths ([IO.File]::ReadAllText($Serial)) $ExpectedBuild
            $Meta["architecture_paths"]=$Capture
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if (-not $Capture.completed) { throw ("Mask path capture incomplete: "+($Capture.errors -join "; ")) }
            Write-Host "MASK_PATHS_CAPTURE=COMPLETE"
            Write-Host ("CPS_PATH="+$Capture.set_paths.cps+" MSR_PATH="+$Capture.set_paths.msr+" ROUNDTRIP_PATH="+$Capture.set_paths.roundtrip)
            Write-Host ("GATE_CONTRACT="+$Capture.gate_contract+" PENDSV_GUARD="+$Capture.pendsv_guard)
            Write-Host "LAB4_BASELINE_PASS=NOT_MEASURED"
        }
        if ($Job.Role -eq "architecture-probe") {
            $SerialText=[IO.File]::ReadAllText($Serial)
            $Completed=$SerialText.Contains("END_MASK_PROBE") -and
                $SerialText.Contains("kernel=NONE") -and
                $SerialText.Contains("MASK_CLOCK cpu_hz=48000000 setup_ok=1")
            $Rows=[regex]::Matches($SerialText,'(?m)^MASK_CASE [^\r\n]+result=(PASS|FAIL)')
            $Dimensions=[regex]::Matches($SerialText,'(?m)^MASK_CASE kind=(uart_sw|uart_hw|pendsv|systick) thread_psp=([01]) priority=([0-3]) raw_ff=([01]) ')
            $Seen=@{}
            foreach ($Row in $Dimensions) {
                $Key=(@($Row.Groups[1].Value,$Row.Groups[2].Value,$Row.Groups[3].Value,$Row.Groups[4].Value) -join ':')
                $Seen[$Key]=$true
            }
            $MatrixComplete=$Seen.Count -eq 36
            foreach ($Mode in 0,1) {
                foreach ($Kind in @("uart_sw","uart_hw","pendsv","systick")) {
                    foreach ($Level in 0..3) {
                        if (-not $Seen.ContainsKey((@($Kind,$Mode,$Level,0) -join ':'))) { $MatrixComplete=$false }
                    }
                }
                foreach ($Kind in @("pendsv","systick")) {
                    if (-not $Seen.ContainsKey((@($Kind,$Mode,3,1) -join ':'))) { $MatrixComplete=$false }
                }
            }
            $ArchitectureOk=$Completed -and $Rows.Count -eq 36 -and
                $MatrixComplete -and
                $SerialText.Contains("MASK_SUMMARY cases=36 failed=0") -and
                $SerialText -notmatch '(?m)^MASK_CASE [^\r\n]+result=FAIL'
            $NestedRows=[regex]::Matches($SerialText,'(?m)^NEST_CASE target=(pendsv|systick) thread_psp=([01]) arrangement=([0-2]) [^\r\n]+result=(PASS|FAIL)')
            $NestedSeen=@{}
            foreach ($Row in $NestedRows) {
                $Key=(@($Row.Groups[1].Value,$Row.Groups[2].Value,$Row.Groups[3].Value) -join ':')
                $NestedSeen[$Key]=$true
            }
            $ArchitectureOk=$ArchitectureOk -and $NestedRows.Count -eq 12 -and $NestedSeen.Count -eq 12 -and
                $SerialText.Contains("NEST_SUMMARY cases=12 failed=0") -and
                $SerialText -notmatch '(?m)^NEST_CASE [^\r\n]+result=FAIL'
            $Meta["architecture_probe_completed"]=$Completed
            $Meta["architecture_mask_contract"]=if ($ArchitectureOk) { "PASS" } else { "FAIL_OR_INCOMPLETE" }
            $Meta["lab4_baseline_pass"]=$false
            [IO.File]::WriteAllText($Metadata,($Meta | ConvertTo-Json -Depth 8),$Utf8)
            if (-not $ArchitectureOk) { throw "Architecture probe differs from the expected mask behavior or is incomplete. Send its results ZIP." }
            Write-Host "ARCHITECTURE_MASK_CHECK=PASS"
            Write-Host "LAB4_BASELINE_PASS=NOT_MEASURED"
        }
        if ($Job.Role -eq "architecture-paths") { Write-Host ("CAPTURED "+$Prefix) }
        else { Write-Host ("PASS "+$Prefix) }
    } finally { [System.IO.File]::WriteAllBytes($Config,$Original) }
}
} finally {
    try {
        $ResultZip=$Results+".zip"
        Compress-Archive -Path (Join-Path $Results "*") -DestinationPath $ResultZip -Force
        Write-Host ("RESULTS_ZIP="+$ResultZip)
    } catch { Write-Warning "Could not make results ZIP; the original files are still in RESULTS_DIR." }
}
Write-Host ("DONE. Send the results ZIP from: "+$Results)
