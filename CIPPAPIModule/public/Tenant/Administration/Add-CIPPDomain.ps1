<#
.SYNOPSIS
    Adds a domain to a tenant.
.DESCRIPTION
    Adds an unverified custom domain to the tenant via the CIPP API endpoint /api/AddDomain.
    Verify it afterwards with Invoke-CIPPDomainAction -Action verify once the DNS records are in place.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER Domain
    The domain name to add, for example contoso.com.
.EXAMPLE
    Add-CIPPDomain -CustomerTenantID 'contoso.onmicrosoft.com' -Domain 'contoso.com'
#>
function Add-CIPPDomain {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Domain
    )

    Write-Verbose "Adding domain $Domain to tenant $CustomerTenantID"

    $endpoint = '/api/AddDomain'
    $body = @{
        tenantFilter = $CustomerTenantID
        domain       = $Domain
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
