<#
.SYNOPSIS
    Lists generated reports from the CIPP Report Builder, filterable by tenant or report GUID.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListGeneratedReports.

.PARAMETER ReportGUID
    Returns one report, including its blocks and settings. The tenant is ignored when this is set.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to list reports for. Omit it to list the reports of every tenant.

.EXAMPLE
    Get-CIPPGeneratedReports

.EXAMPLE
    Get-CIPPGeneratedReports -CustomerTenantID 'contoso.onmicrosoft.com'

.EXAMPLE
    Get-CIPPGeneratedReports -ReportGUID '<ReportGUID>'
#>
function Get-CIPPGeneratedReports {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ReportGUID,

        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID

    )

    Write-Verbose 'Retrieving ListGeneratedReports from the CIPP API'

    $endpoint = '/api/ListGeneratedReports'
    $params = @{}
    if ($PSBoundParameters.ContainsKey('ReportGUID')) { $params['ReportGUID'] = $ReportGUID }
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $params['tenantFilter'] = $CustomerTenantID }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
