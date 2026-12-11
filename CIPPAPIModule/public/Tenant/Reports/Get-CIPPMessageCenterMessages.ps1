<#
.SYNOPSIS
    Lists Microsoft 365 message center messages for a tenant.
.DESCRIPTION
    Retrieves the Microsoft 365 message center messages via the CIPP API endpoint /api/ListMessageCenterMessages:
    change notices, feature announcements and retirements, planned changes and action-required posts, with
    category, severity, services, tags and action-required-by dates. For AllTenants each message is returned once
    with the tenants it was posted to (Tenants, TenantCount).
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.PARAMETER UseReportDB
    Serve from the reporting database cache instead of live Graph. Much faster, especially for AllTenants.
.EXAMPLE
    Get-CIPPMessageCenterMessages -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPMessageCenterMessages -CustomerTenantID 'AllTenants' -UseReportDB
#>
function Get-CIPPMessageCenterMessages {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting message center messages for tenant $CustomerTenantID"

    $endpoint = '/api/ListMessageCenterMessages'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
