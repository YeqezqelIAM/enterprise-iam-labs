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
 $d='approve-for-review'
 if(-not $r.eligible){$d='reject-ineligible'}
 elseif($r.minutes -le 0 -or $r.minutes -gt 120){$d='reject-duration'}
 elseif(-not $r.approved){$d='reject-no-approval'}
 elseif(-not $r.mfa){$d='reject-no-mfa'}
 elseif([string]::IsNullOrWhiteSpace($r.reason)){$d='reject-no-justification'}
 [ordered]@{id=$r.id;decision=$d}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
