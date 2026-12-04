<#
.SYNOPSIS
    Requires a user to change their password at next sign-in.
.DESCRIPTION
    Sets passwordProfile.forceChangePasswordNextSignIn on the user without resetting the password, via the CIPP API
    endpoint /api/ExecRequirePasswordChange. Not supported for directory-synced users: the backend rejects them.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserID
    The user's object id or user principal name.
.EXAMPLE
    Set-CIPPRequirePasswordChange -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
#>
function Set-CIPPRequirePasswordChange {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID
    )

    Write-Verbose "Requiring password change at next sign-in for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecRequirePasswordChange'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $UserID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
