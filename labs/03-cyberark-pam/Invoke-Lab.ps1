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
 if(-not $r.safe){$f+='missing-safe'}
 if(-not $r.owner){$f+='missing-owner'}
 if(-not $r.managed){$f+='unmanaged'}
 elseif($null -eq $r.days -or $r.days -lt 0){$f+='rotation-unknown'}
 elseif($r.days -gt 30){$f+='rotation-overdue'}
 [ordered]@{id=$r.id;flags=@($f | Sort-Object)}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
