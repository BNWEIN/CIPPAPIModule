# Get-CIPPLogs
## SYNOPSIS
Retrieves CIPP logs from the API.
## DESCRIPTION
The Get-CIPPLogs function retrieves logs from the CIPP API by invoking the "/api/ListLogs" endpoint.
You can filter logs by severity level, date range, tenant, user and more using the available parameters.
The endpoint always pages: the response is { Results, Metadata }. When Metadata.nextLink is set there are more rows; pass it back with -NextLink to get the next page.
# PARAMETERS

## **-Severity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Filters logs by severity level. Accepts any of: debug, info, warn, error, critical, alert.

  ## **-DateFilter**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Date in "yyyyMMdd" format. Defaults to the current date server-side if no date or Days is specified. This should be in the time zone of your CIPP instance (default UTC).

  ## **-StartDate**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Start date for filtering logs in "yyyyMMdd" format. Use with EndDate to specify a date range.

  ## **-EndDate**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
End date for filtering logs in "yyyyMMdd" format. Use with StartDate to specify a date range.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Returns the last N calendar days (at most 90) in the instance time zone. Ignored when DateFilter, StartDate or EndDate is given.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs for this tenant (substring of the tenant domain, or the tenant ID).

  ## **-User**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs written by this user. Wildcards are allowed (e.g. '*@contoso.com').

  ## **-API**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs whose API name matches this regular expression.

  ## **-IP**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs whose source IP contains this text.

  ## **-AppId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs from this application ID (exact match).

  ## **-Search**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs whose message contains this text (case-insensitive).

  ## **-StandardTemplateId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs written by the standards template with this GUID.

  ## **-ScheduledTaskId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs written by the scheduled task with this GUID.

  ## **-BaselineRunId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only logs written by the baseline run with this GUID.

  ## **-LogEntryId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Returns a single log entry by its RowKey. The date filters are not applied; pass DateFilter for entries with a legacy GUID RowKey that were not written today.

  ## **-CountsOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns per-API and per-severity counts for the matching rows instead of the rows themselves.

  ## **-NextLink**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The continuation token from a previous response's Metadata.nextLink, to fetch the next page.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPLogs
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPLogs -Severity "Alert" -DateFilter "20240711"
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPLogs -StartDate "20240701" -EndDate "20240731"
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPLogs -Severity "Error" -StartDate "20240701" -EndDate "20240731"
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPLogs -Days 7 -CustomerTenantID 'contoso.onmicrosoft.com' -User '*admin*' -API 'Standards' -Search 'failed'
```
 #### EXAMPLE 6
```powershell
PS > Get-CIPPLogs -IP '203.0.113.' -AppId '00000000-0000-0000-0000-000000000000'
```
 #### EXAMPLE 7
```powershell
PS > Get-CIPPLogs -Days 2 -ScheduledTaskId '11111111-2222-3333-4444-555555555555'
```
 #### EXAMPLE 8
```powershell
PS > Get-CIPPLogs -LogEntryId '2517454925412345678-abc123'
```
 #### EXAMPLE 9
```powershell
PS > Get-CIPPLogs -Days 30 -CountsOnly
```
 #### EXAMPLE 10
```powershell
PS > $Page = Get-CIPPLogs -Days 7; while ($Page.Metadata.nextLink) { $Page = Get-CIPPLogs -Days 7 -NextLink $Page.Metadata.nextLink }
```

