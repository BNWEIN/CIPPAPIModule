<#
.SYNOPSIS
    Lists licence assignment changes for a tenant.
.DESCRIPTION
    Retrieves one row per licence added to or removed from a user in the last 30 days, with who made the change
    (a user or an app such as group-based licensing), read from the Entra directory audit log, via the CIPP API
    endpoint /api/ListLicenseChanges. The live audit log needs Entra ID P1.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'. AllTenants always reads the report database cache.
.PARAMETER Totals
    Return one row per licence with how many times it was added and removed and the users involved, instead of one row per change.
.PARAMETER UseReportDB
    Serve from the reporting database cache instead of the live audit log.
.EXAMPLE
    Get-CIPPLicenseChanges -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPLicenseChanges -CustomerTenantID 'AllTenants' -Totals
#>
function Get-CIPPLicenseChanges {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$Totals,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting licence changes for tenant $CustomerTenantID"

    $endpoint = '/api/ListLicenseChanges'
    $params = @{
        tenantFilter = $CustomerTenantID
        Totals       = $Totals.IsPresent
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
