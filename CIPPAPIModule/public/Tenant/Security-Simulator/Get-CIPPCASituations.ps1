<#
.SYNOPSIS
    Evaluates predefined sign-in situations against a tenant's Conditional Access.
.DESCRIPTION
    Calls the /api/ListCASituations endpoint. Evaluates every predefined sign-in situation (admin, user and
    guest personas under unmanaged devices, foreign locations, legacy clients, device-code flow, risk levels
    and more) live against the tenant's Conditional Access through the What If API, and names the control
    missing wherever a sign-in gets through.
.PARAMETER CustomerTenantID
    The tenant to evaluate (domain or GUID). AllTenants is not supported.
.PARAMETER AdminUserId
    Object id of the account to sign in as for the admin persona. Picked from the cached users when omitted.
.PARAMETER UserUserId
    Object id of the account to sign in as for the user persona. Picked from the cached users when omitted.
.PARAMETER GuestUserId
    Object id of the account to sign in as for the guest persona. Picked from the cached users when omitted.
.PARAMETER Country
    Two-letter country code the foreign-country sign-ins come from. Defaults to RU server-side.
.EXAMPLE
    Get-CIPPCASituations -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPCASituations -CustomerTenantID 'contoso.onmicrosoft.com' -AdminUserId '6f1e2d3c-4b5a-6978-8a9b-0c1d2e3f4a5b' -Country 'BR'
#>
function Get-CIPPCASituations {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$AdminUserId,

        [Parameter(Mandatory = $false)]
        [string]$UserUserId,

        [Parameter(Mandatory = $false)]
        [string]$GuestUserId,

        [Parameter(Mandatory = $false)]
        [string]$Country
    )

    Write-Verbose "Evaluating Conditional Access sign-in situations for tenant $CustomerTenantID"

    $endpoint = '/api/ListCASituations'
    $params = @{
        tenantFilter = $CustomerTenantID
        adminUserId  = $AdminUserId
        userUserId   = $UserUserId
        guestUserId  = $GuestUserId
        country      = $Country
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
