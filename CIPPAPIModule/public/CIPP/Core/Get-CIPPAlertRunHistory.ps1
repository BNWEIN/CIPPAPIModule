<#
.SYNOPSIS
    Lists scripted alert runs, newest first.
.DESCRIPTION
    Calls /api/ListAlertRunHistory. One row per scripted alert run per tenant: start time, duration,
    outcome (Completed, Skipped, Failed or Not reported) and how many alert items were new, reopened,
    continuing, resolved or snoozed. A run that found nothing still has a row.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants'.
.PARAMETER Days
    Days of history to return, 1 to 30. Defaults to 1 server-side.
.PARAMETER TaskId
    Only runs of this alert, by its scheduled task RowKey.
.PARAMETER Outcome
    Only runs with these outcomes: Completed, Skipped, Failed, Not reported.
.EXAMPLE
    Get-CIPPAlertRunHistory -CustomerTenantID 'AllTenants' -Days 7
.EXAMPLE
    Get-CIPPAlertRunHistory -CustomerTenantID 'contoso.onmicrosoft.com' -Outcome Failed, 'Not reported'
#>
function Get-CIPPAlertRunHistory {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 30)]
        [int]$Days,

        [Parameter(Mandatory = $false)]
        [string]$TaskId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Completed', 'Skipped', 'Failed', 'Not reported')]
        [string[]]$Outcome
    )

    Write-Verbose "Getting alert run history for $CustomerTenantID"

    $endpoint = '/api/ListAlertRunHistory'
    $params = @{
        tenantFilter = $CustomerTenantID
        TaskId       = $TaskId
        Outcome      = $Outcome -join ','
    }
    if ($PSBoundParameters.ContainsKey('Days')) { $params.Days = $Days }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
