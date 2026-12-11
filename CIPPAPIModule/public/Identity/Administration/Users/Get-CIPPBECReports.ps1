<#
.SYNOPSIS
    Lists stored Business Email Compromise (BEC) runs.
.DESCRIPTION
    Lists every stored BEC run (case id, user, status, threat level and score, when it was extracted, who requested
    it) for a tenant, or for every tenant with 'AllTenants', via the CIPP API endpoint /api/ListBECReports.
    Optionally narrowed to one user.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants'.
.PARAMETER UserID
    Narrow the list to one user's run history (user object id).
.EXAMPLE
    Get-CIPPBECReports -CustomerTenantID 'AllTenants'
.EXAMPLE
    Get-CIPPBECReports -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90'
#>
function Get-CIPPBECReports {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$UserID
    )

    Write-Verbose "Getting BEC runs for tenant $CustomerTenantID"

    $endpoint = '/api/ListBECReports'
    $params = @{
        tenantFilter = $CustomerTenantID
        userId       = $UserID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
