<#
.SYNOPSIS
    Lists the Microsoft 365 service health overview for a tenant.
.DESCRIPTION
    Retrieves the current health status of each Microsoft 365 cloud service (Exchange Online, SharePoint Online,
    Microsoft Teams, Entra ID, Intune and others), for example serviceOperational, serviceDegradation or
    serviceInterruption, via the CIPP API endpoint /api/ListServiceHealthOverviews.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.PARAMETER UseReportDB
    Serve from the reporting database cache instead of live Graph. Much faster, especially for AllTenants.
.EXAMPLE
    Get-CIPPServiceHealthOverviews -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPServiceHealthOverviews -CustomerTenantID 'AllTenants' -UseReportDB
#>
function Get-CIPPServiceHealthOverviews {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting service health overviews for tenant $CustomerTenantID"

    $endpoint = '/api/ListServiceHealthOverviews'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
