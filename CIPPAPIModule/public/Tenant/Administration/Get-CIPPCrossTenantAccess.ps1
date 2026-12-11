<#
.SYNOPSIS
    Lists a tenant's cross-tenant access settings.
.DESCRIPTION
    Calls the /api/ListCrossTenantAccess endpoint. Returns the default settings (isDefault) and each partner
    organisation with its own settings. Graph is read live unless -UseReportDB is given or the tenant is
    AllTenants, which always reads the reporting database cache. Cached reads return the first page of the
    cache (up to 5000 rows), which covers every row except on very large AllTenants reports.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or AllTenants.
.PARAMETER UseReportDB
    Read the CIPP reporting database cache instead of live Graph. A tenant with nothing cached returns a
    404 asking to sync the data first.
.EXAMPLE
    Get-CIPPCrossTenantAccess -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPCrossTenantAccess -CustomerTenantID 'AllTenants'
#>
function Get-CIPPCrossTenantAccess {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting cross-tenant access settings for tenant $CustomerTenantID"

    $endpoint = '/api/ListCrossTenantAccess'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
