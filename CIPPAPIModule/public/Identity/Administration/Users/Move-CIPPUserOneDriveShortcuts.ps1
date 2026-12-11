<#
.SYNOPSIS
    Moves a user's OneDrive root shortcuts into the Shortcuts folder.
.DESCRIPTION
    Moves every OneDrive shortcut in the user's drive root that is not already under the Shortcuts folder into it,
    or only the one given by -ItemID, via the CIPP API endpoint /api/ExecMigrateOneDriveShortCuts.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserPrincipalName
    The user whose OneDrive shortcuts to move.
.PARAMETER ItemID
    Drive item id of one root shortcut to move. Omit to move all root shortcuts.
.EXAMPLE
    Move-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com'
.EXAMPLE
    Move-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -ItemID '01ABCDEFGHIJKLMNOPQRSTUVWXYZ234567'
#>
function Move-CIPPUserOneDriveShortcuts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $false)]
        [ValidatePattern('\S')]
        [string]$ItemID
    )

    Write-Verbose "Moving OneDrive root shortcuts into Shortcuts for $UserPrincipalName in tenant $CustomerTenantID"

    $endpoint = '/api/ExecMigrateOneDriveShortCuts'
    $body = @{
        tenantFilter = $CustomerTenantID
        username     = $UserPrincipalName
    }
    if ($ItemID) { $body.id = $ItemID }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
