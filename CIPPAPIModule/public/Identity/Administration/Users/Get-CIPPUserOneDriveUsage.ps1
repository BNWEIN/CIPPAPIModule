<#
.SYNOPSIS
    Gets the OneDrive storage usage of one user.
.DESCRIPTION
    Returns the storage used, the storage quota and the web address of one user's OneDrive, via the CIPP API
    endpoint /api/ListUserOneDriveUsage. The API answers 404 when the user has no OneDrive.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.PARAMETER UserID
    The user's object ID or user principal name.
.EXAMPLE
    Get-CIPPUserOneDriveUsage -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
#>
function Get-CIPPUserOneDriveUsage {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID
    )

    Write-Verbose "Getting OneDrive usage for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ListUserOneDriveUsage'
    $params = @{
        tenantFilter = $CustomerTenantID
        userId       = $UserID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
