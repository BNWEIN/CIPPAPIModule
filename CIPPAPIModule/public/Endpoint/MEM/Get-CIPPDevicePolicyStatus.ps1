<#
.SYNOPSIS
    Lists the policies applied to one Intune device and their status.
.DESCRIPTION
    Retrieves the configuration, compliance and enrollment policies applied to one Intune managed device and their
    status, using the same reports as the device page in Intune, via the CIPP API endpoint
    /api/ListDevicePolicyStatus. The response is wrapped in Results. With -Report all, Results holds configuration,
    compliance and enrollment plus an errors entry naming any report that failed.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER DeviceId
    Intune managed device id (GUID).
.PARAMETER Report
    Which report to read: configuration, compliance, enrollment, or all for every report in one response.
    Defaults to all.
.EXAMPLE
    Get-CIPPDevicePolicyStatus -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceId '3f1c2b4a-0000-0000-0000-000000000000'
.EXAMPLE
    Get-CIPPDevicePolicyStatus -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceId '3f1c2b4a-0000-0000-0000-000000000000' -Report compliance
#>
function Get-CIPPDevicePolicyStatus {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$DeviceId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('configuration', 'compliance', 'enrollment', 'all')]
        [string]$Report = 'all'
    )

    Write-Verbose "Getting $Report policy status for device $DeviceId in tenant $CustomerTenantID"

    $endpoint = '/api/ListDevicePolicyStatus'
    $params = @{
        tenantFilter = $CustomerTenantID
        deviceId     = $DeviceId
        report       = $Report
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
