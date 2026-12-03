<#
.SYNOPSIS
    Gets when a tenant's apps and their credentials last signed in.
.DESCRIPTION
    Calls the /api/ListAppSignInActivity endpoint, which reads the CIPP DB caches of the Entra sign-in
    activity reports (Entra ID P1). apps holds one entry per app that signed in, by appId (its last sign-in
    of any kind, delegated and app-only); credentials holds one entry per secret or certificate that signed
    in, by keyId. Each list says whether and when it was collected: measure idle time from then, not from now.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPAppSignInActivity -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPAppSignInActivity {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting app sign-in activity for tenant $CustomerTenantID"

    $endpoint = '/api/ListAppSignInActivity'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
