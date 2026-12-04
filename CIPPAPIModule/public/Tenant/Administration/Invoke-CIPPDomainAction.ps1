<#
.SYNOPSIS
    Verifies, deletes or sets as default a domain in a tenant.
.DESCRIPTION
    Runs a domain action against a tenant's domain via the CIPP API endpoint /api/ExecDomainAction.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER Domain
    The domain name to act on, for example contoso.com.
.PARAMETER Action
    The action to run: verify (check the DNS verification record), delete (remove the domain from the tenant)
    or setDefault (make it the tenant's default domain).
.EXAMPLE
    Invoke-CIPPDomainAction -CustomerTenantID 'contoso.onmicrosoft.com' -Domain 'contoso.com' -Action verify
#>
function Invoke-CIPPDomainAction {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Domain,

        [Parameter(Mandatory = $true)]
        [ValidateSet('verify', 'delete', 'setDefault')]
        [string]$Action
    )

    Write-Verbose "Running domain action $Action on $Domain in tenant $CustomerTenantID"

    $endpoint = '/api/ExecDomainAction'
    $body = @{
        tenantFilter = $CustomerTenantID
        domain       = $Domain
        Action       = $Action
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
