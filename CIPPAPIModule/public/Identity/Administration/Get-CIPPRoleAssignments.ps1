<#
.SYNOPSIS
    Lists Entra directory role assignments with their PIM assignment type.
.DESCRIPTION
    Returns one row per principal, role and scope showing whether the assignment is Permanent, Active (time-bound),
    ActivatedFromEligible or Eligible, whether it is held directly or through a group, the scope and the role's PIM
    policy summary, via the CIPP API endpoint /api/ListRoleAssignments. For a single tenant, roles nobody holds are
    included as Unassigned rows unless -ExcludeUnassigned is set. AllTenants is served from the reporting cache.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants'.
.PARAMETER PrincipalId
    Restrict to one principal (object id).
.PARAMETER RoleTemplateId
    Restrict to one role template id.
.PARAMETER PermanentOnly
    Only return permanent (active, no end date) assignments.
.PARAMETER ExcludeUnassigned
    Leave out the Unassigned rows for roles nobody holds (single tenant only).
.EXAMPLE
    Get-CIPPRoleAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -ExcludeUnassigned
.EXAMPLE
    Get-CIPPRoleAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -PrincipalId '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -PermanentOnly
#>
function Get-CIPPRoleAssignments {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$PrincipalId,

        [Parameter(Mandatory = $false)]
        [string]$RoleTemplateId,

        [Parameter(Mandatory = $false)]
        [switch]$PermanentOnly,

        [Parameter(Mandatory = $false)]
        [switch]$ExcludeUnassigned
    )

    Write-Verbose "Getting role assignments for tenant $CustomerTenantID"

    $endpoint = '/api/ListRoleAssignments'
    $params = @{
        tenantFilter      = $CustomerTenantID
        principalId       = $PrincipalId
        roleTemplateId    = $RoleTemplateId
        permanentOnly     = $PermanentOnly.IsPresent
        # The backend includes unassigned roles unless this is exactly 'false'
        includeUnassigned = if ($ExcludeUnassigned) { 'false' } else { 'true' }
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
