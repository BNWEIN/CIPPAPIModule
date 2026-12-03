<#
.SYNOPSIS
    Shows how a Conditional Access policy was evaluated against recent sign-ins.
.DESCRIPTION
    Calls the /api/ListCAPolicyImpact endpoint, like the Entra portal's Policy impact view: interactive
    sign-ins per UTC day split by the policy's result (success, failure, not applied and the report-only
    equivalents), totals for the window, and a capped sample of sign-ins per day where the policy's
    controls were not met.
.PARAMETER CustomerTenantID
    The tenant the policy lives in (domain or GUID).
.PARAMETER PolicyId
    Id of the Conditional Access policy.
.PARAMETER Days
    The window in days: 1, 7 or 30. Defaults to 7 server-side.
.PARAMETER Segment
    Return only one 10-day segment of the window, counted from 0. Only a 30 day window has more than
    one segment (0 to 2), so 1 and 2 need -Days 30.
.EXAMPLE
    Get-CIPPCAPolicyImpact -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e'
.EXAMPLE
    Get-CIPPCAPolicyImpact -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e' -Days 30 -Segment 1
#>
function Get-CIPPCAPolicyImpact {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$PolicyId,

        [Parameter(Mandatory = $false)]
        [ValidateSet(1, 7, 30)]
        [int]$Days,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 2)]
        [int]$Segment
    )

    if ($Segment -gt 0 -and $Days -ne 30) {
        throw 'Segment 1 and 2 only exist in a 30 day window. Use -Days 30, or leave -Segment out.'
    }

    Write-Verbose "Getting impact of CA policy $PolicyId in tenant $CustomerTenantID"

    $endpoint = '/api/ListCAPolicyImpact'
    $params = @{
        tenantFilter = $CustomerTenantID
        GUID         = $PolicyId
    }
    # Sent only when given: the backend rejects an empty Days or Segment
    if ($PSBoundParameters.ContainsKey('Days')) { $params.Days = $Days }
    if ($PSBoundParameters.ContainsKey('Segment')) { $params.Segment = $Segment }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
