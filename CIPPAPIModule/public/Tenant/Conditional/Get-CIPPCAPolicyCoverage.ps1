<#
.SYNOPSIS
    Resolves which users a Conditional Access policy covers.
.DESCRIPTION
    Calls the /api/ListCAPolicyCoverage endpoint. Resolves identity assignment coverage for a single
    Conditional Access policy: which users are touched by includes or exclusions, their net status
    (covered or excluded), and why (users, transitive groups, roles, guests, special tokens). Does not
    evaluate apps, locations, or sign-in what-if conditions.
.PARAMETER CustomerTenantID
    The tenant the policy lives in (domain or GUID).
.PARAMETER PolicyId
    Id of the Conditional Access policy.
.EXAMPLE
    Get-CIPPCAPolicyCoverage -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e'
#>
function Get-CIPPCAPolicyCoverage {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$PolicyId
    )

    Write-Verbose "Getting coverage of CA policy $PolicyId in tenant $CustomerTenantID"

    $endpoint = '/api/ListCAPolicyCoverage'
    $params = @{
        tenantFilter = $CustomerTenantID
        GUID         = $PolicyId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
