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
 $f=@()
 if(('invoice-create' -in $r.roles -and 'invoice-approve' -in $r.roles) -or ('vendor-maintain' -in $r.roles -and 'payment-release' -in $r.roles)){$f+='sod-conflict'}
 if(-not $r.approval){$f+='missing-approval'}
 if(-not $r.reviewed){$f+='missing-review'}
 [ordered]@{id=$r.id;flags=@($f | Sort-Object)}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
