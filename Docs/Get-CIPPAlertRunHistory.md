# Get-CIPPAlertRunHistory
## SYNOPSIS
Lists scripted alert runs, newest first.
## DESCRIPTION
Calls /api/ListAlertRunHistory. One row per scripted alert run per tenant: start time, duration,
outcome (Completed, Skipped, Failed or Not reported) and how many alert items were new, reopened,
continuing, resolved or snoozed. A run that found nothing still has a row.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants'.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Days of history to return, 1 to 30. Defaults to 1 server-side.

  ## **-TaskId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only runs of this alert, by its scheduled task RowKey.

  ## **-Outcome**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only runs with these outcomes: Completed, Skipped, Failed, Not reported.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAlertRunHistory -CustomerTenantID 'AllTenants' -Days 7
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPAlertRunHistory -CustomerTenantID 'contoso.onmicrosoft.com' -Outcome Failed, 'Not reported'
```
