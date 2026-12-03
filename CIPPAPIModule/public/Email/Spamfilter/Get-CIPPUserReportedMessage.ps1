<#
.SYNOPSIS
    Retrieves the raw EML content of a user reported message.
.DESCRIPTION
    Calls /api/ListUserReportedMessage. Tries the quarantine store first (Export-QuarantineMessage),
    then reads the message from the recipient's or reporter's mailbox via Graph. Returns
    InternetMessageId, Message (EML text), EmlBase64, Header and Source (Quarantine or Mailbox).
.PARAMETER CustomerTenantID
    The tenant the message was reported in (domain or GUID).
.PARAMETER InternetMessageId
    The Internet Message ID of the reported message, as returned by Get-CIPPUserReportedMessages.
.PARAMETER RecipientEmail
    Mailbox to read the message from when it is not in quarantine.
.PARAMETER ReporterEmail
    Second mailbox to try when it is not in quarantine (the user who reported it).
.EXAMPLE
    Get-CIPPUserReportedMessage -CustomerTenantID 'contoso.onmicrosoft.com' -InternetMessageId '<abc123@mail.example.com>' -RecipientEmail 'user@contoso.com'
#>
function Get-CIPPUserReportedMessage {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$InternetMessageId,

        [Parameter(Mandatory = $false)]
        [string]$RecipientEmail,

        [Parameter(Mandatory = $false)]
        [string]$ReporterEmail
    )

    Write-Verbose "Getting reported message $InternetMessageId in $CustomerTenantID"

    $endpoint = '/api/ListUserReportedMessage'
    $params = @{
        tenantFilter      = $CustomerTenantID
        InternetMessageId = $InternetMessageId
        RecipientEmail    = $RecipientEmail
        ReporterEmail     = $ReporterEmail
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
