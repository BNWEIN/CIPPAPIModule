<#
.SYNOPSIS
    Lists the stored Non-Human Identity (NHI) runs.
.DESCRIPTION
    Calls the /api/ListNHIReports endpoint. Lists every stored NHI run (case id, app, status, level, evidence
    level and score, the impact of the app's access, when it was extracted, who requested it) for a tenant,
    or for every tenant. Runs are kept until deleted; this list never reads the result payloads.
.PARAMETER CustomerTenantID
    The tenant to list runs for (domain or GUID). Optional, defaults to AllTenants server-side.
.PARAMETER ServicePrincipalId
    Narrow the list to one app's run history (service principal object id).
.EXAMPLE
    Get-CIPPNHIReports
.EXAMPLE
    Get-CIPPNHIReports -CustomerTenantID 'contoso.onmicrosoft.com' -ServicePrincipalId '2f1d3c4b-5a69-4e7d-8c9b-0a1b2c3d4e5f'
#>
function Get-CIPPNHIReports {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$ServicePrincipalId
    )

    Write-Verbose "Getting NHI reports for tenant $CustomerTenantID"

    $endpoint = '/api/ListNHIReports'
    $params = @{
        servicePrincipalId = $ServicePrincipalId
    }
    # An empty tenantFilter would bypass the server-side AllTenants default
    if ($CustomerTenantID) { $params.tenantFilter = $CustomerTenantID }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
