# Offline synthetic model. PowerShell 7. Not executed in the build environment.
[CmdletBinding()]
param([string]$InputPath = (Join-Path $PSScriptRoot 'sample.json'))
$ErrorActionPreference='Stop'
$data=@(Get-Content -LiteralPath $InputPath -Raw | ConvertFrom-Json)
$seen=@{}
foreach($r in $data){
 if($null -eq $r -or $r.id -isnot [string] -or [string]::IsNullOrWhiteSpace($r.id)){throw 'Missing record id'}
 if($seen.ContainsKey($r.id)){throw 'Duplicate record id'}
 $seen[$r.id]=$true
}
$rows=@(foreach($r in $data){
 $s='low'
 if($r.risk -notin @('low','medium','high') -or $r.failures -lt 0 -or $r.new_device -isnot [bool]){$s='review'}
 elseif($r.risk -eq 'high' -or ($r.failures -ge 5 -and $r.new_device)){$s='high'}
 elseif($r.failures -ge 5 -or $r.risk -eq 'medium' -or $r.new_device){$s='medium'}
 [ordered]@{id=$r.id;severity=$s}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
