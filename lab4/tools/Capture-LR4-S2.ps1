[CmdletBinding()]
param([string]$CliPath = "", [switch]$OnFatal, [string]$OutputDirectory = "")
$ErrorActionPreference="Stop"
Set-StrictMode -Version Latest
$Root=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot ".."))
$CaptureProtocol=if ($OnFatal) { "live-cli-assert-v1" } else { "live-cli-v3" }
$CapturePrefix=if ($OnFatal) { "assert-state" } else { "s2-state" }
$Scenario=if ($OnFatal) { "tests/scenarios/smoke.yaml" } else { "tests/scenarios/s2-state-capture.yaml" }
$Diagram=if ($OnFatal) { "tests/diagrams/smoke.json" } else { "diagram.json" }
$TriggerDescription=if ($OnFatal) { "live CLI FATAL then immediate pause" } else { "live CLI generation=2 match then 2 seconds wall time" }
$Manifest=Get-Content -LiteralPath (Join-Path $Root "build/variants.json") -Raw | ConvertFrom-Json
$ExpectedBuild=$Manifest.variants.normal.build_id
foreach ($Name in @("firmware.bin","firmware.hex","firmware.elf")) {
    $Actual=(Get-FileHash -LiteralPath (Join-Path $Root ("build/"+$Name)) -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($Actual -ne $Manifest.variants.normal.sha256.PSObject.Properties[$Name].Value) { throw "Firmware hash mismatch: $Name" }
}
$ConfigPath=Join-Path $Root "wokwi.toml"
$Config=[IO.File]::ReadAllBytes($ConfigPath)
$ConfigText=[IO.File]::ReadAllText($ConfigPath)
if ($ConfigText -notmatch '(?m)^firmware\s*=\s*"build/firmware.hex"\s*$' -or
    $ConfigText -notmatch '(?m)^elf\s*=\s*"build/firmware.elf"\s*$') {
    throw "Restore normal build/firmware.hex and build/firmware.elf in wokwi.toml before capture."
}
if (-not $CliPath) {
    $CliPath=Join-Path $Root "wokwi-cli-win-x64.exe"
    if (-not (Test-Path -LiteralPath $CliPath -PathType Leaf)) {
        $Found=Get-Command "wokwi-cli" -ErrorAction SilentlyContinue
        if ($Found) { $CliPath=$Found.Source }
    }
}
if (-not (Test-Path -LiteralPath $CliPath -PathType Leaf)) { throw "Copy wokwi-cli-win-x64.exe into the lab4 folder." }
$CliPath=(Resolve-Path -LiteralPath $CliPath).Path
if ([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) {
    $Secure=Read-Host "Paste Wokwi CI token (hidden)" -AsSecureString
    $env:WOKWI_CLI_TOKEN=([Net.NetworkCredential]::new("",$Secure)).Password.Trim()
}
if ([string]::IsNullOrWhiteSpace($env:WOKWI_CLI_TOKEN)) { throw "No token entered." }
$Version=((& $CliPath --version) | Out-String).Trim()
$RunId=Get-Date -Format "yyyyMMdd-HHmmss"
$Results=if ($OutputDirectory) { [IO.Path]::GetFullPath($OutputDirectory) }
    else { Join-Path $Root ("results/"+$CapturePrefix+"-"+$RunId) }
[void](New-Item -ItemType Directory -Path $Results -Force)
$Serial=Join-Path $Results ($CapturePrefix+".log")
$Vcd=Join-Path $Results ($CapturePrefix+".vcd")
$Stdout=Join-Path $Results ($CapturePrefix+".cli.log")
$Stderr=Join-Path $Results ($CapturePrefix+".stderr.log")
$Utf8=New-Object Text.UTF8Encoding($false)
$script:RspLog=New-Object 'Collections.Generic.List[string]'
$script:Stream=$null
$Tcp=$null
$Process=$null
$ProcessStarted=$false
$Failure=$null
$Captured=$false
$script:OutTask=$null;$script:ErrTask=$null
$script:OutEnded=$false;$script:ErrEnded=$false
$script:OutWriter=$null;$script:ErrWriter=$null
$script:TriggerSeen=$false;$script:FirmwareFatal=$false
$script:CliProcess=$null
$Meta=[ordered]@{
    domain="Wokwi_PAUSED_DIAGNOSTIC_NOT_TIMING_BENCHMARK";build=$ExpectedBuild
    started_local=(Get-Date).ToString("o");cli_version=$Version
    firmware_bin_sha256=$Manifest.variants.normal.sha256.'firmware.bin'
    firmware_hex_sha256=$Manifest.variants.normal.sha256.'firmware.hex'
    elf_sha256=$Manifest.variants.normal.sha256.'firmware.elf'
    capture_protocol=$CaptureProtocol
    trigger=$TriggerDescription;captured=$false;capture_on_fatal=[bool]$OnFatal;scenario=$Scenario;diagram=$Diagram
}

function Write-Raw([string]$Text) {
    $Data=[Text.Encoding]::ASCII.GetBytes($Text)
    $script:Stream.Write($Data,0,$Data.Length)
    $script:Stream.Flush()
}
function Write-Rsp([string]$PacketText) {
    $Checksum=0
    foreach ($Byte in [Text.Encoding]::ASCII.GetBytes($PacketText)) { $Checksum=($Checksum+$Byte) -band 255 }
    Write-Raw ('$'+$PacketText+'#'+('{0:x2}' -f $Checksum))
    [void]$script:RspLog.Add("send "+$PacketText)
}
function Read-One {
    $Value=$script:Stream.ReadByte()
    if ($Value -lt 0) { throw "Debugger disconnected." }
    return $Value
}
function Read-Rsp {
    for ($Attempt=0;$Attempt -lt 3;$Attempt++) {
        do { $Value=Read-One } while ($Value -ne 36)
        $Raw=New-Object Text.StringBuilder
        $Checksum=0
        while (($Value=Read-One) -ne 35) {
            [void]$Raw.Append([char]$Value)
            $Checksum=($Checksum+$Value) -band 255
            if ($Raw.Length -gt 131072) { throw "Debugger packet too large." }
        }
        $High=Read-One;$Low=Read-One
        $Expected=[Convert]::ToInt32(([string][char]$High+[char]$Low),16)
        if ($Checksum -ne $Expected) { Write-Raw "-";continue }
        Write-Raw "+"
        $Wire=$Raw.ToString()
        $Decoded=New-Object Text.StringBuilder
        for ($Index=0;$Index -lt $Wire.Length;$Index++) {
            $Code=[int][char]$Wire[$Index]
            if ($Code -eq 125) {
                $Index++
                if ($Index -ge $Wire.Length) { throw "Truncated debugger escape." }
                [void]$Decoded.Append([char](([int][char]$Wire[$Index]) -bxor 32))
            } elseif ($Code -eq 42) {
                $Index++
                if ($Index -ge $Wire.Length -or $Decoded.Length -eq 0) { throw "Invalid debugger RLE." }
                $Repeat=([int][char]$Wire[$Index])-29
                if ($Repeat -lt 0) { throw "Invalid debugger repeat count." }
                $Previous=$Decoded[$Decoded.Length-1]
                for ($Count=0;$Count -lt $Repeat;$Count++) { [void]$Decoded.Append($Previous) }
            } else { [void]$Decoded.Append([char]$Code) }
        }
        $Reply=$Decoded.ToString()
        [void]$script:RspLog.Add("recv chars="+$Reply.Length)
        return $Reply
    }
    throw "Repeated debugger checksum error."
}
function Request-Rsp([string]$PacketText,[string]$Pattern) {
    Write-Rsp $PacketText
    for ($Count=0;$Count -lt 32;$Count++) {
        $Reply=Read-Rsp
        if ($Reply -match '^E[0-9a-fA-F]{2}$') { throw ("Debugger rejected "+$PacketText+": "+$Reply) }
        if ($Reply -match $Pattern) { return $Reply }
        if ($Reply -notmatch '^(?:[ST][0-9a-fA-F]{2}|O[0-9a-fA-F]+)') { throw ("Unexpected debugger reply to "+$PacketText) }
    }
    throw "Too many asynchronous debugger replies."
}
function Read-Memory([uint32]$Address,[int]$Length) {
    $Reply=Request-Rsp ("m{0:x8},{1:x}" -f $Address,$Length) '^[0-9a-fA-F]+$'
    if ($Reply.Length -ne 2*$Length) { throw "Short debugger memory response." }
    $Bytes=New-Object byte[] $Length
    for ($Index=0;$Index -lt $Length;$Index++) { $Bytes[$Index]=[Convert]::ToByte($Reply.Substring(2*$Index,2),16) }
    return ,$Bytes
}
function Pump-CliOutput {
    if ($null -eq $script:OutTask) { return }
    while (-not $script:OutEnded -and $script:OutTask.IsCompleted) {
        $Line=$script:OutTask.GetAwaiter().GetResult()
        if ($null -eq $Line) { $script:OutEnded=$true;break }
        $script:OutWriter.WriteLine($Line)
        if (-not $OnFatal -and ($Line.Contains('Expected text matched: "generation=2"') -or
            $Line -match '(?:^|> )SAVE [^\r\n]* generation=2(?!\d)')) {
            $script:TriggerSeen=$true
        }
        if ($Line -match '(?:^|> )FATAL\s') {
            $script:FirmwareFatal=$true
            if ($OnFatal) { $script:TriggerSeen=$true;$Meta["fatal_line"]=$Line }
        }
        $script:OutTask=$script:CliProcess.StandardOutput.ReadLineAsync()
    }
    while (-not $script:ErrEnded -and $script:ErrTask.IsCompleted) {
        $Line=$script:ErrTask.GetAwaiter().GetResult()
        if ($null -eq $Line) { $script:ErrEnded=$true;break }
        $script:ErrWriter.WriteLine($Line)
        $script:ErrTask=$script:CliProcess.StandardError.ReadLineAsync()
    }
}

Write-Host ("RESULTS_DIR="+$Results)
Write-Host ("BUILD="+$ExpectedBuild)
Write-Host ("CAPTURE_PROTOCOL="+$CaptureProtocol)
if ($OnFatal) { Write-Host "Starting the same firmware and Smoke inputs; capturing state when FATAL appears." }
else { Write-Host "Starting the same firmware; capturing task state after the second SAVE." }
try {
    $Listener=New-Object Net.Sockets.TcpListener([Net.IPAddress]::Loopback,0)
    $Listener.Start();$Port=$Listener.LocalEndpoint.Port;$Listener.Stop()
    $Meta["gdb_loopback_port"]=$Port
    $Arguments=@(".","--gdb-server-port",[string]$Port,"--diagram-file",$Diagram,
        "--scenario",$Scenario,"--timeout","45000",
        "--serial-log-file",$Serial,"--vcd-file",$Vcd)
    # Read stdout directly: --serial-log-file can be written only at exit.
    # Explicitly flush our copies so diagnostic logs are always available.
    $Quoted=@($Arguments | ForEach-Object { '"'+$_.Replace('"','\"')+'"' })
    $StartInfo=[Diagnostics.ProcessStartInfo]::new()
    $StartInfo.FileName=$CliPath;$StartInfo.Arguments=($Quoted -join ' ')
    $StartInfo.WorkingDirectory=$Root;$StartInfo.UseShellExecute=$false
    $StartInfo.CreateNoWindow=$true
    $StartInfo.RedirectStandardOutput=$true;$StartInfo.RedirectStandardError=$true
    $Process=[Diagnostics.Process]::new();$Process.StartInfo=$StartInfo
    $script:CliProcess=$Process
    $script:OutWriter=[IO.StreamWriter]::new($Stdout,$false,$Utf8)
    $script:ErrWriter=[IO.StreamWriter]::new($Stderr,$false,$Utf8)
    $script:OutWriter.AutoFlush=$true;$script:ErrWriter.AutoFlush=$true
    if (-not $Process.Start()) { throw "CLI process did not start." }
    $ProcessStarted=$true
    $script:OutTask=$Process.StandardOutput.ReadLineAsync()
    $script:ErrTask=$Process.StandardError.ReadLineAsync()
    $Deadline=(Get-Date).AddSeconds(120)
    while ($null -eq $Tcp) {
        Pump-CliOutput
        if ($Process.HasExited) { throw "CLI exited before debugger connection. See s2-state.stderr.log." }
        if ((Get-Date) -gt $Deadline) { throw "Debugger port did not open." }
        $Candidate=New-Object Net.Sockets.TcpClient
        try { $Candidate.Connect("127.0.0.1",$Port);$Tcp=$Candidate }
        catch { $Candidate.Close();Start-Sleep -Milliseconds 250 }
    }
    $script:Stream=$Tcp.GetStream();$script:Stream.ReadTimeout=20000;$script:Stream.WriteTimeout=10000
    $Stop=Request-Rsp "?" '^[ST][0-9a-fA-F]{2}'
    $Meta["initial_stop"]=$Stop
    $Supported=Request-Rsp "qSupported" '^(?![ST][0-9a-fA-F]{2}|O[0-9a-fA-F]+).*'
    $Meta["gdb_features"]=$Supported
    $Chunk=128
    if ($Supported -match 'PacketSize=([0-9a-fA-F]+)') {
        $PacketLimit=[Convert]::ToInt32($Matches[1],16)
        $Chunk=[Math]::Min(256,[Math]::Floor(($PacketLimit-16)/2))
        if ($Chunk -lt 16) { throw "Debugger packet limit too small." }
    }
    Write-Rsp "c"
    if ($OnFatal) { Write-Host "Waiting for FATAL. No SAVE is required in this mode." }
    else { Write-Host "Waiting for SAVE generation=2 (about 22 simulated seconds)." }
    $Deadline=(Get-Date).AddMinutes(10)
    $NextProgress=(Get-Date).AddSeconds(15)
    while ($true) {
        Pump-CliOutput
        if ($script:TriggerSeen) {
            $Meta["trigger_source"]="live_cli_stdout"
            $Meta["trigger_seen_local"]=(Get-Date).ToString("o")
            break
        }
        if ($script:FirmwareFatal) { throw "Firmware reported FATAL before capture." }
        if ($Process.HasExited) { throw "CLI exited before capture trigger. Logs are preserved." }
        if ((Get-Date) -gt $Deadline) { throw "Capture trigger did not arrive." }
        if ((Get-Date) -gt $NextProgress) {
            if ($OnFatal) { Write-Host "Simulation is running; waiting for FATAL." }
            else { Write-Host "Simulation is running; waiting for the second SAVE." }
            $NextProgress=(Get-Date).AddSeconds(15)
        }
        Start-Sleep -Milliseconds 500
    }
    if (-not $OnFatal) { Start-Sleep -Seconds 2 }
    Write-Host "Pausing and collecting registers and 12 KiB SRAM."
    $Interrupt=[byte[]]@(3);$script:Stream.Write($Interrupt,0,1);$script:Stream.Flush()
    $Stop=Read-Rsp
    if ($Stop -notmatch '^[ST][0-9a-fA-F]{2}') { throw "Debugger did not confirm the pause." }
    $Meta["capture_stop"]=$Stop
    $Registers=Request-Rsp "g" '^[0-9a-fA-Fx]+$'
    [IO.File]::WriteAllText((Join-Path $Results "registers.gdb.txt"),$Registers,$Utf8)
    $Sram=New-Object byte[] 12288
    for ($Offset=0;$Offset -lt $Sram.Length;$Offset+=$Chunk) {
        $Length=[Math]::Min($Chunk,$Sram.Length-$Offset)
        $Part=Read-Memory ([uint32](0x20000000+$Offset)) $Length
        [Array]::Copy($Part,0,$Sram,$Offset,$Length)
    }
    [IO.File]::WriteAllBytes((Join-Path $Results "sram-20000000.bin"),$Sram)
    $Captured=$true;$Meta["captured"]=$true;$Meta["captured_local"]=(Get-Date).ToString("o")
    $Meta["sram_bytes"]=$Sram.Length
    $Meta["optional_register_errors"]=@()
    foreach ($RegisterBlock in @(@("e000e010",16,"systick"),@("e000ed00",40,"scb"),@("e000e100",32,"nvic-enabled"),@("e000e200",32,"nvic-pending"))) {
        try {
            $Address=[Convert]::ToUInt32($RegisterBlock[0],16)
            $Part=Read-Memory $Address ([int]$RegisterBlock[1])
            [IO.File]::WriteAllBytes((Join-Path $Results ($RegisterBlock[2]+".bin")),$Part)
        } catch { $Meta["optional_register_errors"]+=($_.Exception.Message) }
    }
    $Detach=Request-Rsp "D" '^(?:OK)?$'
    if ([string]::IsNullOrEmpty($Detach)) {
        $Meta["detach"]="unsupported; resumed with c"
        Write-Rsp "c"
    } else { $Meta["detach"]="OK" }
    $Tcp.Close();$Tcp=$null;$script:Stream=$null
    Write-Host "State captured. Waiting for the short diagnostic scenario to finish."
    $Deadline=(Get-Date).AddMinutes(4)
    while (-not $Process.HasExited) {
        Pump-CliOutput
        if ((Get-Date) -gt $Deadline) { throw "State captured, but CLI did not finish after detach." }
        Start-Sleep -Milliseconds 500
    }
    $Process.WaitForExit()
    Pump-CliOutput
    $Meta["cli_exit_code"]=$Process.ExitCode
    if ($Process.ExitCode -ne 0) {
        if ($OnFatal -and $script:FirmwareFatal -and $Captured -and $Process.ExitCode -eq 42) {
            $Meta["expected_cli_timeout_after_fatal"]=$true
        } else { throw "State captured; CLI exited with an error. Send the ZIP." }
    }
} catch {
    $Failure=$_.Exception.Message
    $Meta["error"]=$Failure
    Write-Host ("CAPTURE_NOTE="+$Failure)
} finally {
    if ($null -ne $Tcp) { $Tcp.Close() }
    if ($ProcessStarted -and -not $Process.HasExited) { Stop-Process -Id $Process.Id -ErrorAction SilentlyContinue }
    if ($ProcessStarted) {
        try {
            [void]$Process.WaitForExit(3000)
            for ($Flush=0;$Flush -lt 50 -and -not ($script:OutEnded -and $script:ErrEnded);$Flush++) {
                Pump-CliOutput
                Start-Sleep -Milliseconds 20
            }
        } catch { $Meta["output_cleanup_note"]=$_.Exception.Message }
    }
    if ($null -ne $script:OutWriter) { $script:OutWriter.Dispose() }
    if ($null -ne $script:ErrWriter) { $script:ErrWriter.Dispose() }
    $Meta["fatal_seen"]=$script:FirmwareFatal
    $Meta["finished_local"]=(Get-Date).ToString("o")
    $Meta["config_unchanged"]=[Convert]::ToBase64String([IO.File]::ReadAllBytes($ConfigPath)) -eq [Convert]::ToBase64String($Config)
    [IO.File]::WriteAllText((Join-Path $Results "capture.json"),($Meta | ConvertTo-Json -Depth 8),$Utf8)
    [IO.File]::WriteAllLines((Join-Path $Results "debugger-protocol.log"),$script:RspLog,$Utf8)
    $ResultZip=$Results+".zip"
    Compress-Archive -Path (Join-Path $Results "*") -DestinationPath $ResultZip -Force
    Write-Host ("STATE_CAPTURED="+$Captured)
    Write-Host ("RESULTS_ZIP="+$ResultZip)
}
if ($Failure) { throw $Failure }
Write-Host "DONE. Send the state-capture ZIP. This is diagnostic data, not a baseline PASS."
