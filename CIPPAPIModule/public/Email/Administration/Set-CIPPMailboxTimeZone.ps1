<#
.SYNOPSIS
    Sets the time zone of a mailbox.
.DESCRIPTION
    Sets the mailbox time zone and the working hours time zone to a Windows time zone ID via the CIPP API endpoint /api/ExecSetMailboxTimeZone. Existing calendar items are not moved.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER Identity
    The mailbox identity: its UPN, or its ExchangeGuid together with -UserPrincipalName.
.PARAMETER UserPrincipalName
    The mailbox UPN, used as the Exchange anchor and in the result message. Defaults to Identity server-side,
    so pass it whenever Identity is not a UPN.
.PARAMETER TimeZone
    Windows time zone ID to set, e.g. 'British Columbia Standard Time'.
.EXAMPLE
    Set-CIPPMailboxTimeZone -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'user@contoso.com' -TimeZone 'Romance Standard Time'
#>
function Set-CIPPMailboxTimeZone {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Identity,

        [Parameter(Mandatory = $false)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $true)]
        [string]$TimeZone
    )

    Write-Verbose "Setting time zone of $Identity to $TimeZone in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetMailboxTimeZone'
    $body = @{
        tenantFilter = $CustomerTenantID
        Identity     = $Identity
        TimeZone     = $TimeZone
    }
    if ($UserPrincipalName) { $body.UPN = $UserPrincipalName }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
