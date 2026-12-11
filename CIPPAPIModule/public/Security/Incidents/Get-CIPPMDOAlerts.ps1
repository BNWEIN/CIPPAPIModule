<#
.SYNOPSIS
    Lists Defender for Office 365 and Defender for Endpoint alerts for a tenant.
.DESCRIPTION
    Returns the Microsoft Graph security alerts (alerts_v2) whose service source is Microsoft Defender for
    Office 365 or Microsoft Defender for Endpoint, as raw Graph alert objects, via the CIPP API endpoint
    /api/ExecMDOAlertsList. Get-CIPPAlertsList returns every alert source, reshaped with counts.
    With 'AllTenants' the endpoint reads CIPP's cached alert table instead of querying each tenant; when that
    cache is empty the call starts a cache refresh and returns no alerts until it has finished.
.PARAMETER CustomerTenantID
    The tenant to list alerts for (domain or GUID), or 'AllTenants'.
.EXAMPLE
    Get-CIPPMDOAlerts -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPMDOAlerts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Defender for Office 365 and Defender for Endpoint alerts for tenant $CustomerTenantID"

    $endpoint = '/api/ExecMDOAlertsList'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    (Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params).Results
}
