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
 if(@($data | Where-Object {$_.anchor -ceq $r.anchor}).Count -gt 1){$f+='duplicate-anchor'}
 if(@($data | Where-Object {$_.upn -eq $r.upn}).Count -gt 1){$f+='duplicate-upn'}
 if(-not $r.cloudAnchor){$f+='missing-cloud'}
 else{
  if($r.anchor -cne $r.cloudAnchor){$f+='anchor-mismatch'}
  if($r.upn -ne $r.cloudUpn){$f+='upn-mismatch'}
 }
 [ordered]@{id=$r.id;flags=@($f | Sort-Object)}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
