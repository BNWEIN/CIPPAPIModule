<#
.SYNOPSIS
    Enables the auto-expanding archive for a mailbox.
.DESCRIPTION
    Enables the auto-expanding archive (Enable-Mailbox -AutoExpandingArchive) for a mailbox via the CIPP API endpoint /api/ExecEnableAutoExpandingArchive.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserID
    The mailbox identity (UPN, address or ID) to enable the auto-expanding archive on.
.PARAMETER Username
    Display name for the mailbox, used in the result message and log. Defaults to UserID server-side.
.EXAMPLE
    Set-CIPPMailboxAutoExpandingArchive -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
#>
function Set-CIPPMailboxAutoExpandingArchive {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID,

        [Parameter(Mandatory = $false)]
        [string]$Username
    )

    Write-Verbose "Enabling auto-expanding archive for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecEnableAutoExpandingArchive'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $UserID
        username     = $Username
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
