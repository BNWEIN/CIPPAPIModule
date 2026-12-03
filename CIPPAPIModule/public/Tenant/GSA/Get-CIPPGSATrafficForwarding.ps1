<#
.SYNOPSIS
    Gets the Global Secure Access traffic forwarding profiles of a tenant.
.DESCRIPTION
    Calls the /api/ListGSATrafficForwarding endpoint. Returns the Microsoft 365, Internet Access and Private
    Access traffic forwarding profiles, read live, with who each profile is assigned to, its policy groups,
    the remote networks that use it and, for the Internet profile, the custom bypass and acquire
    destinations. Each profile also carries the Conditional Access policies that target it and a warning
    when the tenant lacks the license the profile needs. A part that could not be read is null and named
    in readErrors.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPGSATrafficForwarding -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPGSATrafficForwarding {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Global Secure Access traffic forwarding profiles for tenant $CustomerTenantID"

    $endpoint = '/api/ListGSATrafficForwarding'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
