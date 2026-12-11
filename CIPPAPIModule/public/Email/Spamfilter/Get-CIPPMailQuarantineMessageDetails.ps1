<#
.SYNOPSIS
    Retrieves the Defender analysis details of a quarantined message.
.DESCRIPTION
    Calls /api/ListMailQuarantineMessageDetails. Returns threats, delivery, authentication, URLs and
    attachments from the Graph analyzedEmails API, falling back to parsing the message headers for
    tenants without Defender for Office 365 Plan 2. The response holds Results and Metadata.
.PARAMETER CustomerTenantID
    The tenant the message is quarantined in (domain or GUID).
.PARAMETER Identity
    The quarantine message Identity (NetworkMessageId\RecipientGuid), as returned by Get-CIPPMailQuarantine.
.EXAMPLE
    Get-CIPPMailQuarantineMessageDetails -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'c14401cf-aa9a-465b-cfd5-08d0f0d1993f\4c2ca98e-94ea-db3a-7eb8-3b63657d4db7'
#>
function Get-CIPPMailQuarantineMessageDetails {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Identity
    )

    Write-Verbose "Getting analysis details of quarantined message $Identity in $CustomerTenantID"

    $endpoint = '/api/ListMailQuarantineMessageDetails'
    $params = @{
        tenantFilter = $CustomerTenantID
        Identity     = $Identity
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
