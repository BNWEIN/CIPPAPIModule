<#
.SYNOPSIS
    Lists everyone who holds a privileged Entra directory role, directly or through a group.
.DESCRIPTION
    Returns one row per user, service principal or other holder of a privileged Entra directory role, with the
    roles held, how each is held (directly, through a group, or eligible through PIM for Groups), whether any of it
    is permanent, and one detail row per role in Assignments, via the CIPP API endpoint /api/ListPrivilegedAccess.
    Always served from the reporting database cache: sync RolesAndAssignments, Groups and
    PIMGroupEligibilitySchedules to refresh it. A tenant with no cached role data answers 404.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants'.
.EXAMPLE
    Get-CIPPPrivilegedAccess -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPPrivilegedAccess {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting privileged access report for tenant $CustomerTenantID"

    $endpoint = '/api/ListPrivilegedAccess'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
