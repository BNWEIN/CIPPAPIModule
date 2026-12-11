<#
.SYNOPSIS
    ListAlertResults.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListAlertResults: the tracked alert items for a tenant with their status (Open, Snoozed or Resolved). Open and Snoozed items are always returned.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query, or 'AllTenants'.

.PARAMETER IncludeResolved
    Optional. Also returns Resolved items, limited to those resolved within the last -Days days.

.PARAMETER Days
    Optional. How many days back -IncludeResolved looks for resolved items. Defaults to 2 server-side, at most 366.

.EXAMPLE
    Get-CIPPAlertResults -CustomerTenantID '<CustomerTenantID>'

.EXAMPLE
    Get-CIPPAlertResults -CustomerTenantID '<CustomerTenantID>' -IncludeResolved -Days 14
    Also returns the items resolved in the last 14 days.
#>
function Get-CIPPAlertResults {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeResolved,

        [Parameter(Mandatory = $false)]
        [int]$Days

    )

    Write-Verbose 'Retrieving ListAlertResults from the CIPP API'

    $endpoint = '/api/ListAlertResults'
    $params = @{
        tenantFilter               = $CustomerTenantID
    }
    if ($IncludeResolved.IsPresent) { $params['IncludeResolved'] = $true }
    if ($PSBoundParameters.ContainsKey('Days')) { $params['Days'] = $Days }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
