<#
.SYNOPSIS
    Lists the failing compliance settings on non-compliant Intune devices.
.DESCRIPTION
    Retrieves cached failing compliance settings on non-compliant Intune managed devices, one row per device per
    setting, from the NoncompliantDevicesAndSettingsV3 export in the CIPP reporting database, via the CIPP API
    endpoint /api/ListDeviceNonCompliance. Each row carries the device's current compliance state. Always reads
    the cache, so it is empty until the Intune report data has been synced.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.EXAMPLE
    Get-CIPPDeviceNonCompliance -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPDeviceNonCompliance {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting non-compliant device settings for tenant $CustomerTenantID"

    $endpoint = '/api/ListDeviceNonCompliance'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
