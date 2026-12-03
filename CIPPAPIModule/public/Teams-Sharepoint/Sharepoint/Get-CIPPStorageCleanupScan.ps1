<#
.SYNOPSIS
    Gets the cached SharePoint storage cleanup scan for a tenant.
.DESCRIPTION
    Reads the cached storage cleanup scan (per-site document libraries with version estimates and recycle bin
    totals) via the CIPP API endpoint /api/ListStorageCleanupScan. Returns a summary plus a scans map keyed by
    site URL. No live enumeration is performed; the data comes from the StorageCleanupScan cache.
.PARAMETER CustomerTenantID
    The tenant to read the scan for (domain or GUID).
.EXAMPLE
    Get-CIPPStorageCleanupScan -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPStorageCleanupScan {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting the storage cleanup scan for $CustomerTenantID"

    $endpoint = '/api/ListStorageCleanupScan'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
