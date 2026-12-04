<#
.SYNOPSIS
    Removes one OneDrive shortcut from a user's drive.
.DESCRIPTION
    Deletes the shortcut drive item from the user's OneDrive, via the CIPP API endpoint /api/ExecRemoveOneDriveShortCut.
    The shared folder it points to is not affected.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserPrincipalName
    The user whose OneDrive holds the shortcut.
.PARAMETER ItemID
    Drive item id of the shortcut (see Get-CIPPUserOneDriveShortcuts). The backend deletes whatever drive item
    this id points to without checking that it is a shortcut, so only pass ids taken from that list.
.PARAMETER Name
    Name of the shortcut, used in the result message and log only.
.EXAMPLE
    Remove-CIPPUserOneDriveShortcut -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -ItemID '01ABCDEFGHIJKLMNOPQRSTUVWXYZ234567' -Name 'Finance'
#>
function Remove-CIPPUserOneDriveShortcut {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $true)]
        [string]$ItemID,

        [Parameter(Mandatory = $false)]
        [string]$Name
    )

    Write-Verbose "Removing OneDrive shortcut $ItemID for $UserPrincipalName in tenant $CustomerTenantID"

    $endpoint = '/api/ExecRemoveOneDriveShortCut'
    $body = @{
        tenantFilter = $CustomerTenantID
        username     = $UserPrincipalName
        id           = $ItemID
        name         = $Name
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
