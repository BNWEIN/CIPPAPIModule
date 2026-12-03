<#
.SYNOPSIS
    Lists Entra directory roles with their PIM assignment breakdown.
.DESCRIPTION
    Returns one row per role (per tenant for AllTenants) with the role's definition, how many principals hold it
    permanently, eligibly or time-bound, the role's PIM policy summary, a Members list and the full assignment rows,
    via the CIPP API endpoint /api/ListPIMRoles. Roles nobody holds are included for a single tenant.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants' (always served from the reporting database cache).
.PARAMETER RoleTemplateId
    Restrict to one role template id.
.PARAMETER PrincipalId
    Restrict to the roles one principal (object id) holds.
.PARAMETER UseReportDB
    Read a single tenant from the reporting database cache instead of live Graph.
.EXAMPLE
    Get-CIPPPIMRoles -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPPIMRoles -CustomerTenantID 'contoso.onmicrosoft.com' -RoleTemplateId '62e90394-69f5-4237-9190-012177145e10'
#>
function Get-CIPPPIMRoles {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$RoleTemplateId,

        [Parameter(Mandatory = $false)]
        [string]$PrincipalId,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting PIM roles for tenant $CustomerTenantID"

    $endpoint = '/api/ListPIMRoles'
    $params = @{
        tenantFilter   = $CustomerTenantID
        roleTemplateId = $RoleTemplateId
        principalId    = $PrincipalId
        UseReportDB    = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
