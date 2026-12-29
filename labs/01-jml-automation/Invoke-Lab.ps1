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
$mapping=@{HR=@('HR');IT=@('IT');Sales=@('Sales')}
$rows=@(foreach($r in $data){
 if($r.state -notin @('joiner','mover','leaver') -or ($r.state -ne 'leaver' -and -not $mapping.ContainsKey($r.dept))){
  [ordered]@{id=$r.id;decision='review';add=@();remove=@();disable=$false};continue
 }
 $target=@();if($r.state -ne 'leaver'){$target=@($mapping[$r.dept])}
 [ordered]@{id=$r.id;decision='plan';add=@($target | Where-Object {$_ -notin $r.groups} | Sort-Object);remove=@($r.groups | Where-Object {$_ -notin $target} | Sort-Object);disable=($r.state -eq 'leaver')}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
