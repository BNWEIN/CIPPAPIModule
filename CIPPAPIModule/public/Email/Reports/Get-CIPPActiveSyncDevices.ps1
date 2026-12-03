<#
.SYNOPSIS
    Lists all ActiveSync mobile devices registered across Exchange Online mailboxes in a tenant.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListActiveSyncDevices.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query. 'AllTenants' always reads the report database cache.

.PARAMETER UseReportDB
    Retrieves the devices from the CIPP report database cache instead of live Exchange Online data.

.EXAMPLE
    Get-CIPPActiveSyncDevices -CustomerTenantID '<CustomerTenantID>'

.EXAMPLE
    Get-CIPPActiveSyncDevices -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
#>
function Get-CIPPActiveSyncDevices {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB

    )

    Write-Verbose 'Retrieving ListActiveSyncDevices from the CIPP API'

    $endpoint = '/api/ListActiveSyncDevices'
    $params = @{
        tenantFilter               = $CustomerTenantID
    }
    if ($UseReportDB.IsPresent) { $params['UseReportDB'] = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
