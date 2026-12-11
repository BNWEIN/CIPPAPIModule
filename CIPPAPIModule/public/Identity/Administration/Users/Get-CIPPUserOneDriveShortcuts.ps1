<#
.SYNOPSIS
    Lists the OneDrive shortcuts of one user.
.DESCRIPTION
    Lists OneDrive remoteItem shortcuts for a user from the drive root and the Shortcuts folder, via the CIPP API
    endpoint /api/ListUserOneDriveShortcuts. Give -UserPrincipalName or -UserID (at least one): the backend resolves
    the user principal name from the id when only the id is given.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.PARAMETER UserPrincipalName
    The user's principal name. Either this or -UserID is required.
.PARAMETER UserID
    The user's object id. Either this or -UserPrincipalName is required.
.EXAMPLE
    Get-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com'
.EXAMPLE
    Get-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90'
#>
function Get-CIPPUserOneDriveShortcuts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $false)]
        [string]$UserID
    )

    if (-not $UserPrincipalName -and -not $UserID) {
        throw 'Specify -UserPrincipalName or -UserID.'
    }

    Write-Verbose "Getting OneDrive shortcuts for $($UserPrincipalName ? $UserPrincipalName : $UserID) in tenant $CustomerTenantID"

    $endpoint = '/api/ListUserOneDriveShortcuts'
    $params = @{
        tenantFilter      = $CustomerTenantID
        userPrincipalName = $UserPrincipalName
        userId            = $UserID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
