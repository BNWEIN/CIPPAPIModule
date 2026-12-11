<#
.SYNOPSIS
    Retrieves the message headers of a quarantined message.
.DESCRIPTION
    Calls /api/ListMailQuarantineMessageHeader (Get-QuarantineMessageHeader).
.PARAMETER CustomerTenantID
    The tenant the message is quarantined in (domain or GUID).
.PARAMETER Identity
    The quarantine message Identity (NetworkMessageId\RecipientGuid), as returned by Get-CIPPMailQuarantine.
.EXAMPLE
    Get-CIPPMailQuarantineMessageHeader -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'c14401cf-aa9a-465b-cfd5-08d0f0d1993f\4c2ca98e-94ea-db3a-7eb8-3b63657d4db7'
#>
function Get-CIPPMailQuarantineMessageHeader {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Identity
    )

    Write-Verbose "Getting headers of quarantined message $Identity in $CustomerTenantID"

    $endpoint = '/api/ListMailQuarantineMessageHeader'
    $params = @{
        tenantFilter = $CustomerTenantID
        Identity     = $Identity
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
