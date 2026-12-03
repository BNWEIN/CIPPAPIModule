<#
.SYNOPSIS
    Lists SharePoint Advanced Management access reports, or the rows of one.
.DESCRIPTION
    Lists the SharePoint Advanced Management site permissions and user permissions reports generated in a
    tenant, with their status, via the CIPP API endpoint /api/ListSharePointAccessReports. With -ReportId,
    returns the rows of that completed report instead (counts only, no file or folder names). Needs SharePoint
    Advanced Management in the tenant.
.PARAMETER CustomerTenantID
    The tenant to read reports from (domain or GUID). AllTenants is not supported.
.PARAMETER ReportId
    A completed report to return the rows of, instead of listing the reports.
.EXAMPLE
    Get-CIPPSharePointAccessReports -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPSharePointAccessReports -CustomerTenantID 'contoso.onmicrosoft.com' -ReportId '6b1f2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d'
#>
function Get-CIPPSharePointAccessReports {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [guid]$ReportId
    )

    Write-Verbose "Getting SharePoint access reports for $CustomerTenantID"

    $endpoint = '/api/ListSharePointAccessReports'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($ReportId) { $params.ReportId = $ReportId }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
