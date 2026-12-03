# Get-CIPPMessageTrace
## SYNOPSIS
Retrieves the message trace for a specific customer tenant ID.
## DESCRIPTION
The Get-CIPPMessageTrace function runs a message trace for a customer tenant through the CIPP API endpoint /api/ListMessageTrace.
Give a window with -Days or -StartDate/-EndDate (at most 10 days, within the last 90), or give -MessageId / -MessageTraceId
alone to sweep the last 90 days. The other parameters filter the results.
With -TraceDetail it returns the delivery events of one traced message instead (needs -ID and -Recipient).
The response is an object with Results (the rows) and Metadata (row count, data source, and any error).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the customer tenant ID for which the message trace needs to be retrieved. This parameter is mandatory.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the number of days back from now to search (at most 10). Takes precedence over StartDate/EndDate.

  ## **-Sender**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more sender email addresses to filter the message trace results on.

  ## **-Recipient**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more recipient email addresses to filter the message trace results on. With -TraceDetail, the single recipient whose delivery events to return.

  ## **-StartDate**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Start of the search window: a date string or Unix time in seconds.

  ## **-EndDate**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
End of the search window: a date string or Unix time in seconds.

  ## **-MessageId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Internet message ID to search for. Without a date window the last 90 days are searched.

  ## **-MessageTraceId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The message trace ID to search for. Without a date window the last 90 days are searched.

  ## **-Status**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more delivery statuses to filter on, for example Delivered, Failed, FilteredAsSpam.

  ## **-Subject**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Subject text to filter on, matched as set by SubjectFilterType.

  ## **-SubjectFilterType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
How Subject is matched: StartsWith (the default server-side), Contains or EndsWith.

  ## **-ToIP**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Destination IP address to filter on.

  ## **-FromIP**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Source IP address to filter on. Only applied when the backend falls back to Get-MessageTraceV2; Graph cannot filter on it.

  ## **-TraceDetail**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return the delivery events of one traced message (the MessageTraceId given in -ID) for the recipient in -Recipient.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The MessageTraceId of the message to return delivery events for. Used with -TraceDetail.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 7
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 10 -Sender "john.doe@contoso.com"
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -StartDate "2026-11-20" -EndDate "2026-11-25" -Recipient "jane.smith@contoso.com" -Status Delivered, Failed
```
 #### EXAMPLE 4
```powershell
Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -MessageId "<abc123@contoso.com>"
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -Days 2 -Subject "Invoice" -SubjectFilterType Contains -ToIP "203.0.113.10" -FromIP "198.51.100.7" -MessageTraceId "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
```
 #### EXAMPLE 6
```powershell
PS > Get-CIPPMessageTrace -CustomerTenantID "contoso.onmicrosoft.com" -TraceDetail -ID "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0" -Recipient "jane.smith@contoso.com"
```

