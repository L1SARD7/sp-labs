function Read-LR4MaskPaths([string]$SerialText, [string]$ExpectedBuild) {
    $Errors=New-Object System.Collections.ArrayList
    $Rows=@{}
    $Seen=@{}
    $FailureCounts=@{}
    $Expected=@{PATH=48;GATE=8;GUARD=2}
    $Kinds=@{uart_sw=44;uart_hw=44;pendsv=14;systick_hw=15;tim17_sw=38}
    $Header='(?m)^MASK_PATHS build='+[regex]::Escape($ExpectedBuild)+' kernel=NONE protocol=paths-v1 domain=Wokwi\r?$'
    if ([regex]::Matches($SerialText,$Header).Count -ne 1) { [void]$Errors.Add("Exact build/protocol header") }
    if ([regex]::Matches($SerialText,'(?m)^PATH_CLOCK cpu_hz=48000000 setup_ok=1\r?$').Count -ne 1) { [void]$Errors.Add("Clock setup") }
    if ([regex]::Matches($SerialText,'(?m)^END_MASK_PATHS\r?$').Count -ne 1) { [void]$Errors.Add("Capture terminator") }
    foreach ($Family in @("PATH","GATE","GUARD")) {
        $MatchesInFamily=[regex]::Matches($SerialText,('(?m)^'+$Family+'_CASE ([^\r\n]+)'))
        $Rows[$Family]=New-Object System.Collections.ArrayList
        $Seen[$Family]=@{};$Failed=0
        if ($MatchesInFamily.Count -ne $Expected[$Family]) { [void]$Errors.Add($Family+" row count") }
        foreach ($Match in $MatchesInFamily) {
            $Fields=@{}
            foreach ($Piece in $Match.Groups[1].Value.Split(' ')) {
                if ($Piece -notmatch '^([a-z_]+)=(\S+)$' -or $Fields.ContainsKey($Matches[1])) {
                    [void]$Errors.Add($Family+" invalid/duplicate field");continue
                }
                $Fields[$Matches[1]]=$Matches[2]
            }
            $Required=@("kind","thread_psp","handler_primask","handler_ipsr","after_release","result")
            if ($Family -eq "PATH") { $Required+=@("set","release","control","thread_ipsr","mask_before","mask_held","mask_after","source_seen","while_masked") }
            if ($Family -eq "GATE") { $Required+=@("primask","source_seen","while_gated") }
            if ($Family -eq "GUARD") { $Required+=@("primask","work_while_masked","deferred") }
            $Missing=@($Required | Where-Object { -not $Fields.ContainsKey($_) })
            if ($Missing.Count -or $Fields.Count -ne $Required.Count) { [void]$Errors.Add($Family+" field set");continue }
            $Numeric=@($Required | Where-Object { $_ -notin @("kind","set","release","result") })
            if (@($Numeric | Where-Object { $Fields[$_] -notmatch '^\d{1,10}$' }).Count) { [void]$Errors.Add($Family+" numeric field");continue }
            if ($Fields.thread_psp -notin @("0","1") -or $Fields.result -notin @("PASS","FAIL")) { [void]$Errors.Add($Family+" enum field");continue }
            $Key=$Fields.kind+":"+$Fields.thread_psp
            if ($Family -eq "PATH") {
                if ($Fields.kind -notin @("uart_sw","uart_hw","pendsv","systick_hw") -or
                    $Fields.set -notin @("cps","msr","roundtrip") -or $Fields.release -notin @("cps","msr")) { [void]$Errors.Add("PATH coordinates");continue }
                $Key+=" :"+$Fields.set+":"+$Fields.release
            } elseif ($Family -eq "GATE") {
                if ($Fields.kind -notin @("uart_sw","uart_hw","systick_hw","tim17_sw")) { [void]$Errors.Add("GATE coordinates");continue }
            } elseif ($Fields.kind -ne "pendsv") { [void]$Errors.Add("GUARD coordinates");continue }
            if ($Seen[$Family].ContainsKey($Key)) { [void]$Errors.Add($Family+" duplicate coordinates") }
            $Seen[$Family][$Key]=$true
            $Ok=$Fields.after_release -eq "1" -and $Fields.handler_primask -eq "0" -and
                [long]$Fields.handler_ipsr -eq $Kinds[$Fields.kind]
            if ($Family -eq "PATH") {
                $Ok=$Ok -and $Fields.control -eq ([int]$Fields.thread_psp*2).ToString() -and
                    $Fields.thread_ipsr -eq "0" -and $Fields.mask_before -eq "1" -and
                    $Fields.mask_held -eq "1" -and $Fields.mask_after -eq "0" -and
                    $Fields.source_seen -eq "1" -and $Fields.while_masked -eq "0"
            } elseif ($Family -eq "GATE") {
                $Ok=$Ok -and $Fields.primask -eq "0" -and $Fields.source_seen -eq "1" -and $Fields.while_gated -eq "0"
            } else { $Ok=$Ok -and $Fields.primask -eq "1" -and $Fields.work_while_masked -eq "0" }
            if (($Fields.result -eq "PASS") -ne [bool]$Ok) { [void]$Errors.Add($Family+" result contradicts observations") }
            if ($Family -ne "GUARD" -and $Fields.source_seen -ne "1") { [void]$Errors.Add($Family+" source not observed") }
            if ($Fields.result -eq "FAIL") { ++$Failed }
            [void]$Rows[$Family].Add($Fields)
        }
        $FailureCounts[$Family]=$Failed
        if ($Seen[$Family].Count -ne $Expected[$Family]) { [void]$Errors.Add($Family+" unique matrix") }
        $Summary='(?m)^'+$Family+'_SUMMARY cases='+$Expected[$Family]+' failed='+$Failed+'\r?$'
        if ([regex]::Matches($SerialText,$Summary).Count -ne 1) { [void]$Errors.Add($Family+" exact summary") }
    }
    $Routes=[ordered]@{}
    foreach ($Method in @("cps","msr","roundtrip")) {
        $MethodRows=@($Rows.PATH | Where-Object { $_.set -eq $Method })
        $Routes[$Method]=if ($MethodRows.Count -eq 16 -and @($MethodRows | Where-Object { $_.result -ne "PASS" }).Count -eq 0) { "SUPPORTED_IN_CAPTURE" } else { "FAILED_OR_INCOMPLETE" }
    }
    return [pscustomobject]@{
        completed=($Errors.Count -eq 0);protocol="paths-v1";kernel="NONE"
        lab4_baseline_pass=$false;set_paths=$Routes
        gate_contract=if ($FailureCounts.GATE -eq 0 -and $Rows.GATE.Count -eq 8) { "PASS" } else { "FAIL_OR_INCOMPLETE" }
        pendsv_guard=if ($FailureCounts.GUARD -eq 0 -and $Rows.GUARD.Count -eq 2) { "PASS" } else { "FAIL_OR_INCOMPLETE" }
        failed_cases=$FailureCounts;errors=@($Errors)
    }
}
