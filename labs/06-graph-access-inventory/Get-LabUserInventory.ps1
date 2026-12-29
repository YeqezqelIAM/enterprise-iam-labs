# OPTIONAL, read-only, not executed here. Requires Microsoft.Graph.Authentication and Microsoft.Graph.Users.
[CmdletBinding()]
param([Parameter(Mandatory)][guid]$LabTenantId,[Parameter(Mandatory)][guid]$LabUserObjectId)
$ErrorActionPreference='Stop'
Connect-MgGraph -TenantId $LabTenantId.ToString() -Scopes 'User.Read.All' -ContextScope Process -NoWelcome
try {
 if((Get-MgContext).TenantId -ne $LabTenantId.ToString()){throw 'Unexpected tenant'}
 $u=Get-MgUser -UserId $LabUserObjectId.ToString() -Property 'id,accountEnabled,department,assignedLicenses'
 [pscustomobject]@{Enabled=$u.AccountEnabled;Department=$u.Department;LicenseCount=@($u.AssignedLicenses).Count}
} finally {Disconnect-MgGraph | Out-Null}
