<#
.SYNOPSIS
    Lists the configured partner (CSP) tenants.
.DESCRIPTION
    Calls /api/ListPartnerTenants. Returns metadata and token health per partner tenant (never secret
    values) and how many customer tenants each one manages. Requires the Multiple Partner Tenants
    feature flag; without it the API returns an error. Needs the CIPP SuperAdmin role.
.EXAMPLE
    Get-CIPPPartnerTenants
#>
function Get-CIPPPartnerTenants {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting partner tenants'

    $endpoint = '/api/ListPartnerTenants'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
