function Read-LR4S3 {
    param([string]$SerialText, [bool]$RequireTasks = $false)
    $Problems = @()
    # A received stats command can print a partial report during S3. Select
    # the last complete block and read its counters from that same block.
    $Reports = [regex]::Matches($SerialText,'(?s)REPORT build=\S+ scenario=S3 window_us=(\d+) imu_period_us=20000(?:(?!REPORT build=).)*?END_REPORT')
    $Report = if ($Reports.Count) { $Reports[$Reports.Count-1] } else { $null }
    $Window = if ($null -ne $Report) { [long]$Report.Groups[1].Value } else { 0 }
    if ($Window -lt 59000000) { $Problems += 'Full S3 report' }
    $Runs = [regex]::Matches($SerialText,'RUN scenario=S3 seconds=60 t_us=(\d+)')
    $Start = if ($Runs.Count) { [long]$Runs[$Runs.Count-1].Groups[1].Value } else { 0 }
    if (-not $Runs.Count) { $Problems += 'S3 start marker' }
    $Rows = @([regex]::Matches($SerialText,'SAVE t_us=(\d+) duration_us=(\d+) status=(\S+) generation=(\d+)') | Where-Object {
        [long]$_.Groups[1].Value -ge $Start -and [long]$_.Groups[1].Value -lt ($Start + 61000000)
    })
    $Bad = @($Rows | Where-Object { $_.Groups[3].Value -ne 'OK' }).Count
    if ($Rows.Count -ne 35) { $Problems += ('SAVE attempts=' + $Rows.Count + ', expected35') }
    if ($Bad) { $Problems += ('SAVE errors=' + $Bad) }
    $Monotonic = $true
    for ($i=1; $i -lt $Rows.Count; ++$i) {
        if ([long]$Rows[$i].Groups[4].Value -ne ([long]$Rows[$i-1].Groups[4].Value + 1)) { $Monotonic = $false }
    }
    if (-not $Monotonic) { $Problems += 'SAVE generation did not advance' }
    $ReportText = if ($null -ne $Report) { $Report.Value } else { '' }
    $Counter = [regex]::Match($ReportText,'(?m)^COUNTS [^\r\n]* saves=(\d+)')
    if (-not $Counter.Success -or [long]$Counter.Groups[1].Value -ne 35) { $Problems += 'COUNTS completed saves=35' }
    $Verify = [regex]::Matches($SerialText,'SAVED status=(\S+) generation=(\d+) records=(\d+)')
    $Last = if ($Rows.Count) { [long]$Rows[$Rows.Count-1].Groups[4].Value } else { 0 }
    $Verified = if ($Verify.Count) { [long]$Verify[$Verify.Count-1].Groups[2].Value } else { 0 }
    if (-not $Verify.Count -or $Verify[$Verify.Count-1].Groups[1].Value -ne 'OK' -or $Verified -le 0 -or $Verified -ne $Last) {
        $Problems += 'verify must match the last nonzero saved generation'
    }
    foreach ($Marker in @('END_REPORT','DONE suite_finished=1','LOG_END')) {
        if (-not $SerialText.Contains($Marker)) { $Problems += $Marker }
    }
    if ($RequireTasks) {
        foreach ($Name in @('event','sensor','cmd','storage','uart_tx','IDLE')) {
            if ([regex]::Matches($SerialText,('TASK name=' + [regex]::Escape($Name) + ' ')).Count -ne 1) { $Problems += ('TASK ' + $Name) }
        }
        if (-not $SerialText.Contains('END_TASKS')) { $Problems += 'END_TASKS' }
    }
    if ($SerialText.Contains('FATAL')) { $Problems += 'No FATAL allowed' }
    [pscustomobject]@{
        storage_ok = ($Problems.Count -eq 0)
        report_count = $Reports.Count
        selected_window_us = $Window
        save_attempts = $Rows.Count
        save_errors = $Bad
        last_saved_generation = $Last
        verified_generation = $Verified
        errors = @($Problems)
        scope = 'Full capture and storage integrity; performance targets are assessed separately'
    }
}
