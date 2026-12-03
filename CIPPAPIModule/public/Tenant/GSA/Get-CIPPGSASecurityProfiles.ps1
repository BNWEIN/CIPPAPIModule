<#
.SYNOPSIS
    Gets the Global Secure Access security profiles of a tenant.
.DESCRIPTION
    Calls the /api/ListGSASecurityProfiles endpoint. Returns the tenant's security profiles, read live,
    with the filtering policies each one links and the Conditional Access policies that apply it.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPGSASecurityProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPGSASecurityProfiles {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Global Secure Access security profiles for tenant $CustomerTenantID"

    $endpoint = '/api/ListGSASecurityProfiles'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
