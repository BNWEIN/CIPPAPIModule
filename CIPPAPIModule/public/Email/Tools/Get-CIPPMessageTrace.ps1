<#
.SYNOPSIS
    Retrieves the message trace for a specific customer tenant ID.

.DESCRIPTION
    The Get-CIPPMessageTrace function runs a message trace for a customer tenant through the CIPP API endpoint /api/ListMessageTrace.
    Give a window with -Days or -StartDate/-EndDate (at most 10 days, within the last 90), or give -MessageId / -MessageTraceId
    alone to sweep the last 90 days. The other parameters filter the results.
    With -TraceDetail it returns the delivery events of one traced message instead (needs -ID and -Recipient).
    The response is an object with Results (the rows) and Metadata (row count, data source, and any error).

.PARAMETER CustomerTenantID
    Specifies the customer tenant ID for which the message trace needs to be retrieved. This parameter is mandatory.

.PARAMETER Days
    Specifies the number of days back from now to search (at most 10). Takes precedence over StartDate/EndDate.

.PARAMETER StartDate
    Start of the search window: a date string or Unix time in seconds.

.PARAMETER EndDate
    End of the search window: a date string or Unix time in seconds.

.PARAMETER Sender
    One or more sender email addresses to filter the message trace results on.

.PARAMETER Recipient
    One or more recipient email addresses to filter the message trace results on. With -TraceDetail, the single recipient whose delivery events to return.

.PARAMETER MessageId
    The Internet message ID to search for. Without a date window the last 90 days are searched.

.PARAMETER MessageTraceId
    The message trace ID to search for. Without a date window the last 90 days are searched.

.PARAMETER Status
    One or more delivery statuses to filter on, for example Delivered, Failed, FilteredAsSpam.

.PARAMETER Subject
    Subject text to filter on, matched as set by SubjectFilterType.

.PARAMETER SubjectFilterType
    How Subject is matched: StartsWith (the default server-side), Contains or EndsWith.

.PARAMETER ToIP
    Destination IP address to filter on.

.PARAMETER FromIP
    Source IP address to filter on. Only applied when the backend falls back to Get-MessageTraceV2; Graph cannot filter on it.

.PARAMETER TraceDetail
    Return the delivery events of one traced message (the MessageTraceId given in -ID) for the recipient in -Recipient.

.PARAMETER ID
    The MessageTraceId of the message to return delivery events for. Used with -TraceDetail.

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 7
    Retrieves the message trace for the customer tenant ID "contoso.onmicrosoft.com" within the last 7 days.

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 10 -Sender "john.doe@contoso.com"
    Retrieves the message trace for the customer tenant ID "contoso.onmicrosoft.com" within the last 10 days,
    filtering the results to include only messages sent by "john.doe@contoso.com".

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -StartDate "2026-11-20" -EndDate "2026-11-25" -Recipient "jane.smith@contoso.com" -Status Delivered, Failed
    Retrieves messages received by "jane.smith@contoso.com" between the two dates that were delivered or failed.

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -MessageId "<abc123@contoso.com>"
    Searches the last 90 days for the message with that Internet message ID.

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 2 -Subject "Invoice" -SubjectFilterType Contains -ToIP "203.0.113.10" -FromIP "198.51.100.7" -MessageTraceId "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
    Filters on subject text, destination and source IP and a message trace ID.

.EXAMPLE
    Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -TraceDetail -ID "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0" -Recipient "jane.smith@contoso.com"
    Returns the delivery events of that traced message for "jane.smith@contoso.com".
#>
function Get-CIPPMessageTrace {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$Days,
        [Parameter(Mandatory = $false)]
        [string[]]$Sender,
        [Parameter(Mandatory = $false)]
        [string[]]$Recipient,
        [Parameter(Mandatory = $false)]
        [string]$StartDate,
        [Parameter(Mandatory = $false)]
        [string]$EndDate,
        [Parameter(Mandatory = $false)]
        [string]$MessageId,
        [Parameter(Mandatory = $false)]
        [string]$MessageTraceId,
        [Parameter(Mandatory = $false)]
        [string[]]$Status,
        [Parameter(Mandatory = $false)]
        [string]$Subject,
        [Parameter(Mandatory = $false)]
        [ValidateSet('StartsWith', 'Contains', 'EndsWith')]
        [string]$SubjectFilterType,
        [Parameter(Mandatory = $false)]
        [string]$ToIP,
        [Parameter(Mandatory = $false)]
        [string]$FromIP,
        [Parameter(Mandatory = $false)]
        [switch]$TraceDetail,
        [Parameter(Mandatory = $false)]
        [string]$ID
    )

    Write-Verbose "Getting message trace for $CustomerTenantID"
    $endpoint = '/api/ListMessageTrace'
    $body = @{
        tenantFilter = $CustomerTenantID
    }
    $optional = @{
        Days              = 'days'
        StartDate         = 'startDate'
        EndDate           = 'endDate'
        Sender            = 'sender'
        Recipient         = 'recipient'
        MessageId         = 'messageId'
        MessageTraceId    = 'messageTraceId'
        Status            = 'status'
        Subject           = 'subject'
        SubjectFilterType = 'subjectFilterType'
        ToIP              = 'toIP'
        FromIP            = 'fromIP'
        ID                = 'ID'
    }
    foreach ($key in $optional.Keys) {
        if ($PSBoundParameters.ContainsKey($key)) { $body[$optional[$key]] = $PSBoundParameters[$key] }
    }
    if ($TraceDetail.IsPresent) {
        if (-not $ID -or @($Recipient).Count -ne 1) {
            throw 'Parameter combination is not valid. -TraceDetail needs -ID and exactly one -Recipient.'
        }
        $body['traceDetail'] = $true
        $body['recipient'] = $Recipient[0]
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
