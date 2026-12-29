# OPTIONAL, read-only, not executed here. Requires Microsoft.Graph.Authentication and Microsoft.Graph.Reports.
[CmdletBinding()]
param([Parameter(Mandatory)][guid]$LabTenantId,[Parameter(Mandatory)][guid]$LabUserObjectId,[ValidateRange(1,24)][int]$Hours=1)
$ErrorActionPreference='Stop'
Connect-MgGraph -TenantId $LabTenantId.ToString() -Scopes 'AuditLog.Read.All' -ContextScope Process -NoWelcome
try{
 if((Get-MgContext).TenantId -ne $LabTenantId.ToString()){throw 'Unexpected tenant'}
 $start=(Get-Date).ToUniversalTime().AddHours(-$Hours).ToString('yyyy-MM-ddTHH:mm:ssZ')
 $filter="userId eq '$LabUserObjectId' and createdDateTime ge $start"
 $events=@(Get-MgAuditLogSignIn -Filter $filter -Top 100)
 [pscustomobject]@{SampleCount=$events.Count;FailureCount=@($events | Where-Object {$null -ne $_.Status.ErrorCode -and $_.Status.ErrorCode -ne 0}).Count;Hours=$Hours;Limit=100}
}finally{Disconnect-MgGraph | Out-Null}
