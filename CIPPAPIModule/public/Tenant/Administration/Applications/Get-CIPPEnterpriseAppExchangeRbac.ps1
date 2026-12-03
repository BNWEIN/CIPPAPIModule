<#
.SYNOPSIS
    Gets the Exchange access of an enterprise application.
.DESCRIPTION
    Calls the /api/ListEnterpriseAppExchangeRbac endpoint. Returns whether the service principal is
    registered in Exchange, its RBAC for Applications role assignments with their scope, and the
    application access policies that apply to it (its own and those for every app). Also returns the
    Application roles and management scopes of the tenant.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.PARAMETER ServicePrincipalId
    Object id of the enterprise application (service principal).
.EXAMPLE
    Get-CIPPEnterpriseAppExchangeRbac -CustomerTenantID 'contoso.onmicrosoft.com' -ServicePrincipalId '2f1d3c4b-5a69-4e7d-8c9b-0a1b2c3d4e5f'
#>
function Get-CIPPEnterpriseAppExchangeRbac {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ServicePrincipalId
    )

    Write-Verbose "Getting Exchange RBAC for service principal $ServicePrincipalId in tenant $CustomerTenantID"

    $endpoint = '/api/ListEnterpriseAppExchangeRbac'
    $params = @{
        tenantFilter       = $CustomerTenantID
        ServicePrincipalId = $ServicePrincipalId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
