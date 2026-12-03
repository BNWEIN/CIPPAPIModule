<#
.SYNOPSIS
    Lists applications detected on Intune-managed devices in a tenant, optionally including device associations.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListDetectedApps.

.PARAMETER DeviceID
    The DeviceID value sent to the CIPP API.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER IncludeDevices
    The IncludeDevices value sent to the CIPP API.

.PARAMETER UseReportDB
    When specified, reads the DetectedApps cache in the CIPP report database instead of live Microsoft Graph data. AllTenants always reads the cache. Cached rows leave out the device list (use Get-CIPPDetectedAppDevices per app) and ignore -DeviceID and -IncludeDevices.

.EXAMPLE
    Get-CIPPDetectedApps -DeviceID '<DeviceID>' -CustomerTenantID '<CustomerTenantID>' -IncludeDevices '<IncludeDevices>'

.EXAMPLE
    Get-CIPPDetectedApps -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
    Retrieves the cached detected apps for the tenant from the report database.
#>
function Get-CIPPDetectedApps {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$DeviceID,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeDevices,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB

    )

    Write-Verbose 'Retrieving ListDetectedApps from the CIPP API'

    $endpoint = '/api/ListDetectedApps'
    $params = @{
        DeviceID                   = $DeviceID
        tenantFilter               = $CustomerTenantID
        includeDevices             = $IncludeDevices.IsPresent
    }
    if ($UseReportDB.IsPresent) { $params.UseReportDB = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
