<#
.SYNOPSIS
    Gets the Global Secure Access filtering policies of a tenant.
.DESCRIPTION
    Calls the /api/ListGSAFilteringPolicies endpoint. Returns the tenant's filtering policies with their
    rules, read live, and the names of the security profiles that link each one.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPGSAFilteringPolicies -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPGSAFilteringPolicies {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Global Secure Access filtering policies for tenant $CustomerTenantID"

    $endpoint = '/api/ListGSAFilteringPolicies'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
