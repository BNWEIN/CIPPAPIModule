<#
.SYNOPSIS
    Sets the alias of a tenant in CIPP.

.DESCRIPTION
    The Set-CIPPTenantAlias function sets the alias CIPP shows as the display name of a tenant.
    The organization name in Microsoft 365 and the tenant's CIPP tenant groups are not changed.

.PARAMETER CustomerTenantID
    The tenant ID (GUID) of the tenant. A domain name is not accepted, as CIPP would lose the alias
    at the next tenant refresh.

.PARAMETER TenantAlias
    The alias to show for the tenant.

.EXAMPLE
    Set-CIPPTenantAlias -CustomerTenantID "12345678-1234-1234-1234-1234567890ab" -TenantAlias "Contoso, LLC"
    Shows the specified tenant as "Contoso, LLC" in CIPP.
#>
function Set-CIPPTenantAlias {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [guid]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('\S')]
        [string]$TenantAlias
    )

    Write-Verbose "Setting alias '$TenantAlias' for tenant $CustomerTenantID"

    $endpoint = '/api/EditTenant'
    $body = @{
        customerId  = $CustomerTenantID
        tenantAlias = $TenantAlias
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
