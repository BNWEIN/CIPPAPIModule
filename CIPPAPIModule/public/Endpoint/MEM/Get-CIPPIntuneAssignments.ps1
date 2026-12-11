<#
.SYNOPSIS
    Lists the Intune assignments that apply to one user, group or device.
.DESCRIPTION
    Shows every Intune policy, app, script and enrollment profile assigned to a user, group or Intune device, and
    whether it applies, is excluded or depends on an assignment filter, via the CIPP API endpoint
    /api/ListIntuneAssignments. Policies come from the Intune reporting cache; group memberships are read live.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER Type
    What to look up: user, group or device.
.PARAMETER Id
    The user's id or UPN, the group's id, or the Intune managed device id.
.PARAMETER IncludeNested
    Group lookups only: also include assignments to the groups this group is nested in.
.EXAMPLE
    Get-CIPPIntuneAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -Type user -Id 'user@contoso.com'
.EXAMPLE
    Get-CIPPIntuneAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -Type group -Id '3f1c2b4a-0000-0000-0000-000000000000' -IncludeNested
#>
function Get-CIPPIntuneAssignments {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('user', 'group', 'device')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeNested
    )

    Write-Verbose "Getting Intune assignments for $Type $Id in tenant $CustomerTenantID"

    $endpoint = '/api/ListIntuneAssignments'
    $params = @{
        tenantFilter  = $CustomerTenantID
        type          = $Type
        id            = $Id
        includeNested = $IncludeNested.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
