<#
.SYNOPSIS
    Lists who else received mail from a sender, from message-trace metadata.
.DESCRIPTION
    Walks the message trace for the last N days for a sender (optionally narrowed by a subject fragment) and groups
    the recipients: address, internal or external, message count, first and last delivery and the subjects seen,
    via the CIPP API endpoint /api/ListBECPhishingSpread. Metadata only, no message content is read.
.PARAMETER CustomerTenantID
    The tenant to trace in (domain or GUID).
.PARAMETER Sender
    The sender address to trace.
.PARAMETER Subject
    Optional subject fragment to narrow the trace (case-insensitive contains).
.PARAMETER Days
    Look-back in days (1-90). Defaults to 7 server-side.
.EXAMPLE
    Get-CIPPBECPhishingSpread -CustomerTenantID 'contoso.onmicrosoft.com' -Sender 'bad@example.com'
.EXAMPLE
    Get-CIPPBECPhishingSpread -CustomerTenantID 'contoso.onmicrosoft.com' -Sender 'bad@example.com' -Subject 'invoice' -Days 30
#>
function Get-CIPPBECPhishingSpread {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$Sender,

        [Parameter(Mandatory = $false)]
        [string]$Subject,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 90)]
        [int]$Days
    )

    Write-Verbose "Tracing the spread of mail from $Sender in tenant $CustomerTenantID"

    $endpoint = '/api/ListBECPhishingSpread'
    $params = @{
        tenantFilter = $CustomerTenantID
        sender       = $Sender
        subject      = $Subject
    }
    # An empty days value is read as 0 (clamped to 1), so only send it when given
    if ($PSBoundParameters.ContainsKey('Days')) { $params['days'] = $Days }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
