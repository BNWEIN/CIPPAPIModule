<#
.SYNOPSIS
    Retrieves Exchange Online mail flow reports for a tenant.
.DESCRIPTION
    Calls /api/ListMailFlowReports. ReportType MailFlowStatus (the default) returns disposition counts
    per day and direction (Get-MailFlowStatusReport); TrafficSummary returns top sender/recipient
    summaries for a category (Get-MailTrafficSummaryReport). The response holds Results and Metadata
    (ReportType, StartDate, EndDate).
.PARAMETER CustomerTenantID
    The tenant to report on (domain or GUID).
.PARAMETER ReportType
    MailFlowStatus or TrafficSummary. Defaults to MailFlowStatus server-side.
.PARAMETER Days
    Days of history, 1 to 90. Defaults to 14 server-side.
.PARAMETER Category
    The Get-MailTrafficSummaryReport category, only used with TrafficSummary (e.g. TopMailSender,
    TopMailRecipient, TopSpamRecipient, TopMalwareRecipient). Defaults to TopMailSender server-side.
.EXAMPLE
    Get-CIPPMailFlowReport -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPMailFlowReport -CustomerTenantID 'contoso.onmicrosoft.com' -ReportType TrafficSummary -Category TopMailRecipient -Days 30
#>
function Get-CIPPMailFlowReport {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('MailFlowStatus', 'TrafficSummary')]
        [string]$ReportType,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 90)]
        [int]$Days,

        [Parameter(Mandatory = $false)]
        [string]$Category
    )

    Write-Verbose "Getting mail flow report for $CustomerTenantID"

    $endpoint = '/api/ListMailFlowReports'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    # An empty value is not the server default here (empty reportType throws, empty days means 1)
    if ($PSBoundParameters.ContainsKey('ReportType')) { $params.reportType = $ReportType }
    if ($PSBoundParameters.ContainsKey('Days')) { $params.days = $Days }
    if ($PSBoundParameters.ContainsKey('Category')) { $params.category = $Category }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
