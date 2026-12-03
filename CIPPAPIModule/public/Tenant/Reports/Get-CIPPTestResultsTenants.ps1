<#
.SYNOPSIS
    ListTestResultsTenants.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListTestResultsTenants.

.PARAMETER Category
    Restrict to a single category (the framework/area name a test belongs to).

.PARAMETER TestType
    Restrict to a single test type: Identity, Devices or Custom.

.PARAMETER Status
    Narrow the scan to these statuses (comma-separated): Passed, Failed, Investigate, Skipped, Informational and Unlicensed.

.PARAMETER CustomerTenantID
    One or more tenant domains to report on (comma-separated). Omit, or pass 'AllTenants', to query every tenant you may see.

.PARAMETER Risk
    Restrict to a single risk level: High, Medium or Low.

.PARAMETER TestID
    One or more test IDs (comma-separated), e.g. 'CustomScript-<guid>'.

.PARAMETER SummaryOnly
    Leaves out the large ResultMarkdown/ResultDataJson fields for a lighter read.

.PARAMETER RowStatus
    Return rows only for these statuses (comma-separated), while still counting every status the filters match.

.PARAMETER IncludeCounts
    Also return aggregate counts (per status, high-risk failures, distinct tenants). The response becomes { Results, Counts }.

.PARAMETER CountsOnly
    Return only the aggregate counts with no rows. Implies IncludeCounts.

.EXAMPLE
    Get-CIPPTestResultsTenants -Category '<Category>' -TestType '<TestType>' -Status '<Status>' -CustomerTenantID '<CustomerTenantID>' -Risk '<Risk>' -TestID '<TestID>'

.EXAMPLE
    Get-CIPPTestResultsTenants -TestID 'CustomScript-<guid>' -SummaryOnly -RowStatus 'Failed' -IncludeCounts

    Returns the failed rows of one test across every tenant you may see, without the large result fields, plus counts for every status.

.EXAMPLE
    Get-CIPPTestResultsTenants -CustomerTenantID 'contoso.onmicrosoft.com,fabrikam.onmicrosoft.com' -CountsOnly

    Returns only the aggregate counts for two tenants.
#>
function Get-CIPPTestResultsTenants {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Category,

        [Parameter(Mandatory = $false)]
        [string]$TestType,

        [Parameter(Mandatory = $false)]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$Risk,

        [Parameter(Mandatory = $false)]
        [string]$TestID,

        [Parameter(Mandatory = $false)]
        [switch]$SummaryOnly,

        [Parameter(Mandatory = $false)]
        [string]$RowStatus,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeCounts,

        [Parameter(Mandatory = $false)]
        [switch]$CountsOnly

    )

    Write-Verbose 'Retrieving ListTestResultsTenants from the CIPP API'

    $endpoint = '/api/ListTestResultsTenants'
    $params = @{}
    if ($PSBoundParameters.ContainsKey('Category')) { $params['category'] = $Category }
    if ($PSBoundParameters.ContainsKey('TestType')) { $params['testType'] = $TestType }
    if ($PSBoundParameters.ContainsKey('Status')) { $params['status'] = $Status }
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $params['tenantFilter'] = $CustomerTenantID }
    if ($PSBoundParameters.ContainsKey('Risk')) { $params['risk'] = $Risk }
    if ($PSBoundParameters.ContainsKey('TestID')) { $params['testId'] = $TestID }
    if ($SummaryOnly.IsPresent) { $params['summaryOnly'] = 'true' }
    if ($PSBoundParameters.ContainsKey('RowStatus')) { $params['rowStatus'] = $RowStatus }
    if ($IncludeCounts.IsPresent) { $params['includeCounts'] = 'true' }
    if ($CountsOnly.IsPresent) { $params['countsOnly'] = 'true' }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
