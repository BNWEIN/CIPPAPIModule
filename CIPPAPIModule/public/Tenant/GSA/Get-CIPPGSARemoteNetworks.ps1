<#
.SYNOPSIS
    Gets the Global Secure Access remote networks of a tenant.
.DESCRIPTION
    Calls the /api/ListGSARemoteNetworks endpoint. Returns the tenant's remote networks (branch sites), read
    live, with the traffic forwarding profiles each one uses and its device links. Device links are returned
    without their tunnel configuration, which holds the VPN pre-shared key.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPGSARemoteNetworks -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPGSARemoteNetworks {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Global Secure Access remote networks for tenant $CustomerTenantID"

    $endpoint = '/api/ListGSARemoteNetworks'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
