<#
.SYNOPSIS
    Lists the apps holding permissions from CIPP's risky permissions catalog.
.DESCRIPTION
    Calls the /api/ListAppPermissionExposure endpoint. Lists the service principals in one tenant holding
    permissions from CIPP's risky permissions catalog, with a context-aware risk rating and the impact and
    suspicion of each permission. Graph is read live unless -UseReportDB is given.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID). AllTenants is not supported, the report covers one tenant at a time.
.PARAMETER ServicePrincipalId
    Return only this app's row (an empty list when it holds no catalogued permission).
.PARAMETER UseReportDB
    Read the CIPP reporting database cache instead of live Graph.
.EXAMPLE
    Get-CIPPAppPermissionExposure -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPAppPermissionExposure -CustomerTenantID 'contoso.onmicrosoft.com' -ServicePrincipalId '2f1d3c4b-5a69-4e7d-8c9b-0a1b2c3d4e5f' -UseReportDB
#>
function Get-CIPPAppPermissionExposure {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [guid]$ServicePrincipalId,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting app permission exposure for tenant $CustomerTenantID"

    $endpoint = '/api/ListAppPermissionExposure'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    if ($ServicePrincipalId) { $params.ServicePrincipalId = $ServicePrincipalId }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
