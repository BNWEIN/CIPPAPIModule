<#
.SYNOPSIS
    Sets the default MFA method a user is prompted with.
.DESCRIPTION
    Patches the user's signInPreferences.userPreferredMethodForSecondaryAuthentication, via the CIPP API endpoint
    /api/ExecSetDefaultMFAMethod. Ignored at sign-in while system-preferred MFA is enabled for the user.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserID
    The user's object id or user principal name.
.PARAMETER MethodType
    The default second factor: push, oath, voiceMobile, voiceAlternateMobile, voiceOffice or sms.
.EXAMPLE
    Set-CIPPDefaultMFAMethod -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com' -MethodType 'push'
#>
function Set-CIPPDefaultMFAMethod {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('push', 'oath', 'voiceMobile', 'voiceAlternateMobile', 'voiceOffice', 'sms')]
        [string]$MethodType
    )

    Write-Verbose "Setting default MFA method to $MethodType for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetDefaultMFAMethod'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $UserID
        MethodType   = $MethodType
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
