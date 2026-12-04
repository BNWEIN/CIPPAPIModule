<#
.SYNOPSIS
    Removes one entry from a mailbox's trusted or blocked senders list.
.DESCRIPTION
    Removes a sender or domain from the mailbox junk email configuration (Set-MailboxJunkEmailConfiguration), via the
    CIPP API endpoint /api/RemoveTrustedBlockedSender.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserPrincipalName
    The mailbox to change.
.PARAMETER TypeProperty
    The list to remove from: TrustedSendersAndDomains or BlockedSendersAndDomains (the TypeProperty column of
    Get-CIPPUserTrustedBlockedSenders).
.PARAMETER Value
    The sender address or domain to remove.
.EXAMPLE
    Remove-CIPPUserTrustedBlockedSender -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -TypeProperty 'BlockedSendersAndDomains' -Value 'spam.example'
#>
function Remove-CIPPUserTrustedBlockedSender {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $true)]
        [ValidateSet('TrustedSendersAndDomains', 'BlockedSendersAndDomains')]
        [string]$TypeProperty,

        [Parameter(Mandatory = $true)]
        [string]$Value
    )

    Write-Verbose "Removing '$Value' from $TypeProperty for $UserPrincipalName in tenant $CustomerTenantID"

    $endpoint = '/api/RemoveTrustedBlockedSender'
    $body = @{
        tenantFilter      = $CustomerTenantID
        userPrincipalName = $UserPrincipalName
        typeProperty      = $TypeProperty
        value             = $Value
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
