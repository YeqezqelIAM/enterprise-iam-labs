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
 $d='allow'
 if($r.risk -notin @('low','medium','high') -or $r.mfa -isnot [bool] -or $r.compliant -isnot [bool]){$d='review'}
 elseif($r.risk -eq 'high'){$d='block'}
 elseif(-not $r.mfa){$d='require-mfa'}
 elseif(-not $r.compliant){$d='require-compliant-device'}
 [ordered]@{id=$r.id;decision=$d}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
