<#
.SYNOPSIS
    Adds the service provider exclusion to a Conditional Access policy.
.DESCRIPTION
    Excludes service provider users (the partner that holds the tenant's GDAP relationship) from a
    Conditional Access policy via the CIPP API endpoint /api/ExecCAServiceExclusion. The backend only changes
    policies that target all users, all guests/external users or directory roles, and leaves a policy as-is
    when its exclusion already covers the owning partner or all external tenants.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER PolicyId
    ID of the Conditional Access policy to update.
.EXAMPLE
    Add-CIPPCAPolicyServiceExclusion -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '98765432-4321-4321-4321-ba0987654321'
#>
function Add-CIPPCAPolicyServiceExclusion {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$PolicyId
    )

    Write-Verbose "Adding service provider exclusion to Conditional Access policy $PolicyId in tenant $CustomerTenantID"

    $endpoint = '/api/ExecCAServiceExclusion'
    $body = @{
        tenantFilter = $CustomerTenantID
        GUID         = $PolicyId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
