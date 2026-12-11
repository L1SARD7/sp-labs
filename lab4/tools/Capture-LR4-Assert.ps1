[CmdletBinding()]
param([string]$CliPath = "", [string]$OutputDirectory = "")
& (Join-Path $PSScriptRoot "Capture-LR4-S2.ps1") -CliPath $CliPath -OnFatal -OutputDirectory $OutputDirectory
