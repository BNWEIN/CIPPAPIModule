<#
.SYNOPSIS
Retrieves the mailbox details for a specific user in the CIPP system.

.DESCRIPTION
The Get-CIPPUserMailboxDetails function retrieves the mailbox details for a specific user in the CIPP system. It makes an API call to the "/api/listusermailboxdetails" endpoint, passing the customer tenant ID and user ID as parameters.

.PARAMETER CustomerTenantID
The ID of the customer tenant for which to retrieve the mailbox details.

.PARAMETER UserID
The ID of the user for which to retrieve the mailbox details.

.PARAMETER UserMail
The user's email address, used to check whether the user is on the blocked senders list (BlockedForSpam). Without it the check is not scoped to this user, so BlockedForSpam can be wrong.

.EXAMPLE
Get-CIPPUserMailboxDetails -CustomerTenantID "contoso.onmicrosoft.com" -UserID "user@domain.com"
Retrieves the mailbox details for the user with ID "user@domain.com" in the customer tenant with ID "contoso.onmicrosoft.com".

.EXAMPLE
Get-CIPPUserMailboxDetails -CustomerTenantID "contoso.onmicrosoft.com" -UserID "65be49bb-85cb-4d92-9e34-9e855d0c830c" -UserMail "user@contoso.com"
Retrieves the mailbox details for the user, including whether "user@contoso.com" is blocked for spam.

#>

function Get-CIPPUserMailboxDetails {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$UserID,
        [Parameter(Mandatory = $false)]
        [string]$UserMail
    )

    Write-Verbose "Getting user Mailbox Details for $userID"

    $endpoint = '/api/listusermailboxdetails'
    $params = @{
        tenantFilter = $CustomerTenantID
        userId       = $UserID
    }
    if ($PSBoundParameters.ContainsKey('UserMail')) { $params['userMail'] = $UserMail }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
