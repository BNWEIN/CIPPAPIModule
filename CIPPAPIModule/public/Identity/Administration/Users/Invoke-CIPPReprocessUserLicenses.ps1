<#
.SYNOPSIS
    Reprocesses a user's license assignments.
.DESCRIPTION
    Triggers Graph reprocessLicenseAssignment for the user, via the CIPP API endpoint /api/ExecReprocessUserLicenses.
    License assignment states update shortly after.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserID
    The user's object id or user principal name.
.PARAMETER UserPrincipalName
    The user's principal name, used in the result message and log only.
.EXAMPLE
    Invoke-CIPPReprocessUserLicenses -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -UserPrincipalName 'user@contoso.com'
#>
function Invoke-CIPPReprocessUserLicenses {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID,

        [Parameter(Mandatory = $false)]
        [string]$UserPrincipalName
    )

    Write-Verbose "Reprocessing license assignments for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecReprocessUserLicenses'
    $body = @{
        tenantFilter      = $CustomerTenantID
        ID                = $UserID
        userPrincipalName = $UserPrincipalName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
