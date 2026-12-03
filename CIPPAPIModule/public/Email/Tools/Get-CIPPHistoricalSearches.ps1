<#
.SYNOPSIS
    Lists Exchange Online historical searches of a tenant.
.DESCRIPTION
    Calls /api/ListHistoricalSearches (Get-HistoricalSearch): the async message trace/report jobs
    submitted in the last 10 days, newest first. Read only, it does not start a search.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.PARAMETER JobId
    Return only the search with this job id.
.EXAMPLE
    Get-CIPPHistoricalSearches -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPHistoricalSearches -CustomerTenantID 'contoso.onmicrosoft.com' -JobId '2b4f8c1e-0d7a-4c5e-9f3b-6a1d2e3f4a5b'
#>
function Get-CIPPHistoricalSearches {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$JobId
    )

    Write-Verbose "Getting historical searches for $CustomerTenantID"

    $endpoint = '/api/ListHistoricalSearches'
    $params = @{
        tenantFilter = $CustomerTenantID
        jobId        = $JobId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
