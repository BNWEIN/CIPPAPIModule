<#
.SYNOPSIS
    Gets the cyber insurance report for a tenant.
.DESCRIPTION
    Retrieves the cyber insurance application questions CIPP can answer for one tenant via the CIPP API endpoint
    /api/ListCyberInsuranceReport, each with its answer and supporting detail taken from the tenant's stored test
    results, plus summary counts and the age of the underlying data. Needs a single tenant, AllTenants is refused.
.PARAMETER CustomerTenantID
    The tenant to report on (domain or GUID).
.EXAMPLE
    Get-CIPPCyberInsuranceReport -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPCyberInsuranceReport {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting cyber insurance report for tenant $CustomerTenantID"

    $endpoint = '/api/ListCyberInsuranceReport'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
