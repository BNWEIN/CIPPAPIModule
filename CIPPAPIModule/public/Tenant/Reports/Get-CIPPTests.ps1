<#
.SYNOPSIS
    Lists the test results of a tenant.
.DESCRIPTION
    Lists the test results of a tenant via the CIPP API endpoint /api/ListTests, with pass/fail counts per test
    type (Identity, Devices, Custom) and the tenant's Secure Score, MFA state and license data. -ReportID limits
    the results to the tests of one report; -SummaryOnly returns only the counts.
.PARAMETER CustomerTenantID
    The tenant to list test results for (domain or GUID).
.PARAMETER ReportID
    Return only the tests that belong to this report, for example 'cis' (see the ListTestReports endpoint for
    the ids). An unknown id returns no test results.
.PARAMETER SummaryOnly
    Return only the per-type test counts (TenantFilter and TestCounts), without the individual results, Secure
    Score, MFA state or license data.
.EXAMPLE
    Get-CIPPTests -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPTests -CustomerTenantID 'contoso.onmicrosoft.com' -ReportID 'cis' -SummaryOnly
#>
function Get-CIPPTests {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ReportID,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$SummaryOnly
    )

    Write-Verbose "Getting test results for tenant $CustomerTenantID"

    $endpoint = '/api/ListTests'
    $params = @{
        tenantFilter = $CustomerTenantID
        reportId     = $ReportID
    }
    if ($SummaryOnly) { $params.summaryOnly = $true }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
