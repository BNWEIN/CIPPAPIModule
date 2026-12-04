<#
.SYNOPSIS
    Submits a quarantined message to Microsoft for review.
.DESCRIPTION
    Exports a quarantined message and submits it to Microsoft as an email threat submission (Graph security/threatSubmission/emailThreats) via the CIPP API endpoint /api/ExecMailQuarantineSubmit.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER Identity
    The quarantine message Identity, as returned by Get-CIPPMailQuarantine.
.PARAMETER RecipientAddress
    Recipient address of the quarantined message.
.PARAMETER Category
    Submission category: notJunk, spam, phishing or malware.
.EXAMPLE
    Send-CIPPMailQuarantineSubmission -CustomerTenantID 'contoso.onmicrosoft.com' -Identity '4c4b1e0f-...\a1b2c3d4-...' -RecipientAddress 'user@contoso.com' -Category notJunk
#>
function Send-CIPPMailQuarantineSubmission {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Identity,

        [Parameter(Mandatory = $true)]
        [string]$RecipientAddress,

        [Parameter(Mandatory = $true)]
        [ValidateSet('notJunk', 'spam', 'phishing', 'malware')]
        [string]$Category
    )

    Write-Verbose "Submitting quarantined message $Identity as $Category in tenant $CustomerTenantID"

    $endpoint = '/api/ExecMailQuarantineSubmit'
    $body = @{
        tenantFilter     = $CustomerTenantID
        Identity         = $Identity
        RecipientAddress = $RecipientAddress
        category         = $Category
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
