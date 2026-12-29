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
$map=@{HR=@('P2');IT=@('P2')}
$rows=@(foreach($r in $data){
 $f=@();$actual=@($r.licenses)
 if(-not $r.enabled){if($actual.Count -gt 0){$f+='disabled-with-license'}}
 elseif(-not $map.ContainsKey($r.dept)){$f+='unknown-department'}
 else{
  $target=@($map[$r.dept])
  if(@($target | Where-Object {$_ -notin $actual}).Count -gt 0){$f+='missing-license'}
  if(@($actual | Where-Object {$_ -notin $target}).Count -gt 0){$f+='unexpected-license'}
 }
 [ordered]@{id=$r.id;flags=@($f | Sort-Object)}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
