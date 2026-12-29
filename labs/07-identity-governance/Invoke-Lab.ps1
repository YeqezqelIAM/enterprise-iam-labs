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
 $d='pending'
 if(-not $r.owner -or $r.overdue -or $r.review -notin @('approve','deny','pending')){$d='escalate'}
 elseif($r.review -eq 'approve'){$d='retain'}
 elseif($r.review -eq 'deny'){$d='propose-removal'}
 [ordered]@{id=$r.id;decision=$d}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
