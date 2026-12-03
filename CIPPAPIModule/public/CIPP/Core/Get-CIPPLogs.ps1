<#
.SYNOPSIS
Retrieves CIPP logs from the API.

.DESCRIPTION
The Get-CIPPLogs function retrieves logs from the CIPP API by invoking the "/api/ListLogs" endpoint.
You can filter logs by severity level, date range, tenant, user and more using the available parameters.
The endpoint always pages: the response is { Results, Metadata }. When Metadata.nextLink is set there are more rows; pass it back with -NextLink to get the next page.

.PARAMETER Severity
Filters logs by severity level. Accepts any of: debug, info, warn, error, critical, alert.

.PARAMETER DateFilter
Date in "yyyyMMdd" format. Defaults to the current date server-side if no date or Days is specified.
This should be in the time zone of your CIPP instance (default UTC).

.PARAMETER StartDate
Start date for filtering logs in "yyyyMMdd" format.
Use with EndDate to specify a date range.

.PARAMETER EndDate
End date for filtering logs in "yyyyMMdd" format.
Use with StartDate to specify a date range.

.PARAMETER Days
Returns the last N calendar days (at most 90) in the instance time zone. Ignored when DateFilter, StartDate or EndDate is given.

.PARAMETER CustomerTenantID
Only logs for this tenant (substring of the tenant domain, or the tenant ID).

.PARAMETER User
Only logs written by this user. Wildcards are allowed (e.g. '*@contoso.com').

.PARAMETER API
Only logs whose API name matches this regular expression.

.PARAMETER IP
Only logs whose source IP contains this text.

.PARAMETER AppId
Only logs from this application ID (exact match).

.PARAMETER Search
Only logs whose message contains this text (case-insensitive).

.PARAMETER StandardTemplateId
Only logs written by the standards template with this GUID.

.PARAMETER ScheduledTaskId
Only logs written by the scheduled task with this GUID.

.PARAMETER BaselineRunId
Only logs written by the baseline run with this GUID.

.PARAMETER LogEntryId
Returns a single log entry by its RowKey. The date filters are not applied; pass DateFilter for entries with a legacy GUID RowKey that were not written today.

.PARAMETER CountsOnly
Returns per-API and per-severity counts for the matching rows instead of the rows themselves.

.PARAMETER NextLink
The continuation token from a previous response's Metadata.nextLink, to fetch the next page.

.EXAMPLE
Get-CIPPLogs
Retrieves CIPP logs from the API for the current date.

.EXAMPLE
Get-CIPPLogs -Severity "Alert" -DateFilter "20240711"
Retrieves CIPP logs matching "alert" severity on 20240711.

.EXAMPLE
Get-CIPPLogs -StartDate "20240701" -EndDate "20240731"
Retrieves all CIPP logs between July 1, 2024 and July 31, 2024.

.EXAMPLE
Get-CIPPLogs -Severity "Error" -StartDate "20240701" -EndDate "20240731"
Retrieves error logs between July 1, 2024 and July 31, 2024.

.EXAMPLE
Get-CIPPLogs -Days 7 -CustomerTenantID 'contoso.onmicrosoft.com' -User '*admin*' -API 'Standards' -Search 'failed'
Retrieves the last 7 days of Standards logs for a tenant, written by matching users, whose message contains 'failed'.

.EXAMPLE
Get-CIPPLogs -IP '203.0.113.' -AppId '00000000-0000-0000-0000-000000000000'
Retrieves today's logs from a source IP range and application.

.EXAMPLE
Get-CIPPLogs -Days 2 -ScheduledTaskId '11111111-2222-3333-4444-555555555555'
Retrieves the logs of a scheduled task over the last two days. -StandardTemplateId and -BaselineRunId filter the same way.

.EXAMPLE
Get-CIPPLogs -LogEntryId '2517454925412345678-abc123'
Retrieves a single log entry.

.EXAMPLE
Get-CIPPLogs -Days 30 -CountsOnly
Returns per-API and per-severity log counts for the last 30 days.

.EXAMPLE
$Page = Get-CIPPLogs -Days 7; while ($Page.Metadata.nextLink) { $Page = Get-CIPPLogs -Days 7 -NextLink $Page.Metadata.nextLink }
Walks every page of the last 7 days of logs.
#>

function Get-CIPPLogs {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [ValidateSet(
            'error',
            'alert',
            'debug',
            'info',
            'warn',
            'critical'
        )]
        [string]$Severity,
        [Parameter(Mandatory = $false)]
        [string]$DateFilter,
        [Parameter(Mandatory = $false)]
        [string]$StartDate,
        [Parameter(Mandatory = $false)]
        [string]$EndDate,
        [Parameter(Mandatory = $false)]
        [int]$Days,
        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$User,
        [Parameter(Mandatory = $false)]
        [string]$API,
        [Parameter(Mandatory = $false)]
        [string]$IP,
        [Parameter(Mandatory = $false)]
        [string]$AppId,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [string]$StandardTemplateId,
        [Parameter(Mandatory = $false)]
        [string]$ScheduledTaskId,
        [Parameter(Mandatory = $false)]
        [string]$BaselineRunId,
        [Parameter(Mandatory = $false)]
        [string]$LogEntryId,
        [Parameter(Mandatory = $false)]
        [switch]$CountsOnly,
        [Parameter(Mandatory = $false)]
        [string]$NextLink

    )

    $endpoint = '/api/ListLogs'


    $Params = @{
        'Filter' = $True
    }

    if ($Severity) {
        $Params['Severity'] = $Severity
    }
    $optionalParams = @{
        DateFilter         = 'DateFilter'
        StartDate          = 'StartDate'
        EndDate            = 'EndDate'
        Days               = 'Days'
        CustomerTenantID   = 'Tenant'
        User               = 'User'
        API                = 'API'
        IP                 = 'IP'
        AppId              = 'AppId'
        Search             = 'Search'
        StandardTemplateId = 'StandardTemplateId'
        ScheduledTaskId    = 'ScheduledTaskId'
        BaselineRunId      = 'BaselineRunId'
        LogEntryId         = 'logentryid'
        NextLink           = 'nextLink'
    }
    foreach ($key in $optionalParams.Keys) {
        if ($PSBoundParameters.ContainsKey($key)) { $Params[$optionalParams[$key]] = $PSBoundParameters[$key] }
    }
    if ($CountsOnly.IsPresent) { $Params['countsOnly'] = $true }

    Write-Verbose 'Getting CIPP Logs'
    Invoke-CIPPRestMethod -Endpoint $endpoint -Param $Params
}

