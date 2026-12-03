<#
.SYNOPSIS
    Lists Microsoft 365 service health issues for a tenant.
.DESCRIPTION
    Retrieves the incidents and advisories Microsoft has posted about service outages and degradations, with
    their status, impact, affected services and timeline, via the CIPP API endpoint /api/ListServiceHealthIssues.
    For AllTenants each issue is returned once with the tenants it affects (Tenants, TenantCount).
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.PARAMETER Open
    Return only unresolved issues (open incidents and advisories).
.PARAMETER UseReportDB
    Serve from the reporting database cache instead of live Graph. Much faster, especially for AllTenants.
.EXAMPLE
    Get-CIPPServiceHealthIssues -CustomerTenantID 'contoso.onmicrosoft.com' -Open
.EXAMPLE
    Get-CIPPServiceHealthIssues -CustomerTenantID 'AllTenants' -UseReportDB
#>
function Get-CIPPServiceHealthIssues {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$Open,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting service health issues for tenant $CustomerTenantID"

    $endpoint = '/api/ListServiceHealthIssues'
    $params = @{
        tenantFilter = $CustomerTenantID
        Open         = $Open.IsPresent
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
