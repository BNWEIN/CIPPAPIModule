# Get-CIPPMailFlowReport
## SYNOPSIS
Retrieves Exchange Online mail flow reports for a tenant.
## DESCRIPTION
Calls /api/ListMailFlowReports. ReportType MailFlowStatus (the default) returns disposition counts
per day and direction (Get-MailFlowStatusReport); TrafficSummary returns top sender/recipient
summaries for a category (Get-MailTrafficSummaryReport). The response holds Results and Metadata
(ReportType, StartDate, EndDate).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to report on (domain or GUID).

  ## **-ReportType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
MailFlowStatus or TrafficSummary. Defaults to MailFlowStatus server-side.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Days of history, 1 to 90. Defaults to 14 server-side.

  ## **-Category**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Get-MailTrafficSummaryReport category, only used with TrafficSummary (e.g. TopMailSender, TopMailRecipient, TopSpamRecipient, TopMalwareRecipient). Defaults to TopMailSender server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMailFlowReport -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPMailFlowReport -CustomerTenantID 'contoso.onmicrosoft.com' -ReportType TrafficSummary -Category TopMailRecipient -Days 30
```
