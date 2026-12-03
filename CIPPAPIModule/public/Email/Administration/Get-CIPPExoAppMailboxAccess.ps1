<#
.SYNOPSIS
    Lists the mailbox access Exchange gives apps across a tenant.
.DESCRIPTION
    Calls the /api/ListExoAppMailboxAccess endpoint, by Type:
    Roles: every Exchange RBAC for Applications role assignment, with the app, the scope and the role's
    impact and suspicion from the risky permissions catalog.
    Policies: every application access policy, once per policy, with the apps it names ('*' is every app).
    Scopes: every management scope, with how many app and other role assignments use it.
    AvailableRoles: the Application roles that can be assigned, with their impact from the catalog.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID). AllTenants is not supported.
.PARAMETER Type
    Which list to return: Roles, Policies, Scopes or AvailableRoles. The backend rejects any other value.
.EXAMPLE
    Get-CIPPExoAppMailboxAccess -CustomerTenantID 'contoso.onmicrosoft.com' -Type Roles
#>
function Get-CIPPExoAppMailboxAccess {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Roles', 'Policies', 'Scopes', 'AvailableRoles')]
        [string]$Type
    )

    Write-Verbose "Getting Exchange app mailbox access ($Type) for tenant $CustomerTenantID"

    $endpoint = '/api/ListExoAppMailboxAccess'
    $params = @{
        tenantFilter = $CustomerTenantID
        Type         = $Type
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
