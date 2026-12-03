<#
.SYNOPSIS
    Lists Intune-managed devices that have a specific detected application installed, identified by App ID.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListDetectedAppDevices.

.PARAMETER AppID
    The AppID value sent to the CIPP API.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER UseReportDB
    When specified, reads the device list from the DetectedApps cache in the CIPP report database instead of live Microsoft Graph data. AppID is then the id from the cached Get-CIPPDetectedApps -UseReportDB rows.

.EXAMPLE
    Get-CIPPDetectedAppDevices -AppID '<AppID>' -CustomerTenantID '<CustomerTenantID>'

.EXAMPLE
    Get-CIPPDetectedAppDevices -AppID '<AppID>' -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
    Retrieves the devices that have the app installed from the report database cache.
#>
function Get-CIPPDetectedAppDevices {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$AppID,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB

    )

    Write-Verbose 'Retrieving ListDetectedAppDevices from the CIPP API'

    $endpoint = '/api/ListDetectedAppDevices'
    $params = @{
        AppID                      = $AppID
        tenantFilter               = $CustomerTenantID
    }
    if ($UseReportDB.IsPresent) { $params.UseReportDB = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
