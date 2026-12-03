<#
.SYNOPSIS
    Gets baseline alignment data for a tenant, its run history, or the fleet-wide rollup.
.DESCRIPTION
    Retrieves baseline alignment data via the CIPP API endpoint /api/ListBaselineAlignment, in one of three modes:
    - Tenant (default): -CustomerTenantID returns the tenant payload (summary, resolved rows, stage states, deviation feed).
    - History: -CustomerTenantID with -History returns the tenant's run events newest-first, filtered server-side by
      -Since, -Standard, -Outcome and -Mode. With -PageSize it returns one page plus Metadata.nextLink, which goes
      back in as -NextLink for the next, older page.
    - ByStandard: -ByStandard returns the aggregate payload across tenants (fleet score, per-standard rollups,
      tenant summaries, trend, and the accepted/denied deviation list), optionally limited by -BaselineId and -Stage.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID). Not used with -ByStandard.
.PARAMETER History
    Return the tenant's run events instead of the alignment payload.
.PARAMETER Standard
    History filter: standard names, instance keys included (ConditionalAccessTemplate#<id>).
.PARAMETER Outcome
    History filter: outcomes, for example Compliant, Drift, Remediated, Error, Conflict.
.PARAMETER Mode
    History filter: event types. run, compare and oneoff are engine runs; triage, stage and delete are operator and system events.
.PARAMETER Since
    History filter: only events at or after this time.
.PARAMETER PageSize
    History: page size. The response then carries Metadata.nextLink for the next, older page.
.PARAMETER NextLink
    History: paging cursor from the previous page's Metadata.nextLink.
.PARAMETER ByStandard
    Return the aggregate payload across all tenants instead of one tenant.
.PARAMETER BaselineId
    ByStandard: limit the rollup to one baseline (GUID on Get-CIPPBaselines rows).
.PARAMETER Stage
    ByStandard with -BaselineId: limit the rollup further to one stage (1-based stage number).
.EXAMPLE
    Get-CIPPBaselineAlignment -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPBaselineAlignment -CustomerTenantID 'contoso.onmicrosoft.com' -History -Outcome 'Drift', 'Remediated' -Mode 'run' -Since (Get-Date).AddDays(-7) -PageSize 50
.EXAMPLE
    Get-CIPPBaselineAlignment -ByStandard -BaselineId '7c4d1d55-0a4f-4c1e-9b7e-2f3b0b8e6a11' -Stage 1
#>
function Get-CIPPBaselineAlignment {
    [CmdletBinding(DefaultParameterSetName = 'Tenant')]
    param (
        [Parameter(Mandatory = $true, ParameterSetName = 'Tenant')]
        [Parameter(Mandatory = $true, ParameterSetName = 'History')]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true, ParameterSetName = 'History')]
        [switch]$History,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [string[]]$Standard,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [string[]]$Outcome,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [ValidateSet('run', 'compare', 'oneoff', 'triage', 'stage', 'delete')]
        [string[]]$Mode,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [datetime]$Since,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [int]$PageSize,

        [Parameter(Mandatory = $false, ParameterSetName = 'History')]
        [string]$NextLink,

        [Parameter(Mandatory = $true, ParameterSetName = 'ByStandard')]
        [switch]$ByStandard,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByStandard')]
        [guid]$BaselineId,

        [Parameter(Mandatory = $false, ParameterSetName = 'ByStandard')]
        [int]$Stage
    )

    Write-Verbose "Getting baseline alignment ($($PSCmdlet.ParameterSetName))"

    $endpoint = '/api/ListBaselineAlignment'
    $params = switch ($PSCmdlet.ParameterSetName) {
        'Tenant' {
            @{
                tenantFilter = $CustomerTenantID
            }
        }
        'History' {
            @{
                tenantFilter = $CustomerTenantID
                history      = $true
                standard     = $Standard -join ','
                outcome      = $Outcome -join ','
                mode         = $Mode -join ','
                since        = if ($Since) { ([System.DateTimeOffset]$Since).ToUnixTimeSeconds() } else { '' }
                pageSize     = if ($PageSize) { $PageSize } else { '' }
                nextLink     = $NextLink
            }
        }
        'ByStandard' {
            @{
                byStandard = $true
                baselineId = if ($BaselineId) { "$BaselineId" } else { '' }
                stage      = if ($Stage) { $Stage } else { '' }
            }
        }
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
