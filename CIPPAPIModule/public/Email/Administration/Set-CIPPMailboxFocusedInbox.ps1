<#
.SYNOPSIS
    Turns Focused Inbox on or off for a mailbox.
.DESCRIPTION
    Turns Focused Inbox on or off (Set-FocusedInbox) for one mailbox via the CIPP API endpoint /api/ExecSetFocusedInbox.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserID
    Mailbox UPN or address.
.PARAMETER FocusedInboxOn
    True turns Focused Inbox on, false turns it off.
.EXAMPLE
    Set-CIPPMailboxFocusedInbox -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com' -FocusedInboxOn $false
#>
function Set-CIPPMailboxFocusedInbox {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserID,

        [Parameter(Mandatory = $true)]
        [bool]$FocusedInboxOn
    )

    Write-Verbose "Setting Focused Inbox to $FocusedInboxOn for $UserID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetFocusedInbox'
    $body = @{
        tenantFilter   = $CustomerTenantID
        ID             = $UserID
        FocusedInboxOn = $FocusedInboxOn
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
