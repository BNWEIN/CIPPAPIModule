<#
.SYNOPSIS
Sets the external sharing level of a user's OneDrive.

.DESCRIPTION
The Set-CIPPOneDriveSharing function sets the SharingCapability of a user's OneDrive site in the specified customer tenant, via the CIPP API endpoint /api/ExecSetOneDriveSharing.

.PARAMETER CustomerTenantID
The tenant the user belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER UserPrincipalName
The user whose OneDrive is changed. This parameter is mandatory.

.PARAMETER SharingCapability
The sharing level to set: Disabled, ExternalUserSharingOnly, ExternalUserAndGuestSharing or ExistingExternalUserSharingOnly. This parameter is mandatory.

.EXAMPLE
Set-CIPPOneDriveSharing -CustomerTenantID "contoso.onmicrosoft.com" -UserPrincipalName "user@contoso.com" -SharingCapability "Disabled"

Disables external sharing on the OneDrive of user@contoso.com.
#>
function Set-CIPPOneDriveSharing {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,
        [Parameter(Mandatory = $true)]
        [ValidateSet('Disabled', 'ExternalUserSharingOnly', 'ExternalUserAndGuestSharing', 'ExistingExternalUserSharingOnly')]
        [string]$SharingCapability
    )

    Write-Verbose "Setting OneDrive sharing for $UserPrincipalName to $SharingCapability in tenant $CustomerTenantID"
    $endpoint = '/api/ExecSetOneDriveSharing'
    $body = @{
        tenantFilter      = $CustomerTenantID
        UPN               = $UserPrincipalName
        SharingCapability = $SharingCapability
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
