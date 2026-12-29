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
 if($r.protocol -notin @('saml','oidc')){$f+='unsupported-protocol'}
 if($r.issuer -cne 'https://idp.example.invalid'){$f+='unapproved-issuer'}
 if(-not $r.audience){$f+='missing-audience'}
 if($r.callback -cnotin @('https://app.example.invalid/callback','https://app.example.invalid/acs')){$f+='unapproved-callback'}
 if(-not $r.assigned){$f+='unrestricted-assignment'}
 if(-not $r.signed){$f+='missing-signature'}
 [ordered]@{id=$r.id;flags=@($f | Sort-Object)}
})
ConvertTo-Json -InputObject @($rows) -Depth 10
