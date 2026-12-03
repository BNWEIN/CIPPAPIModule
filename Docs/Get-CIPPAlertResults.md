# Get-CIPPAlertResults
## SYNOPSIS
ListAlertResults.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListAlertResults: the tracked alert items for a tenant with their status (Open, Snoozed or Resolved). Open and Snoozed items are always returned.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query, or 'AllTenants'.

  ## **-IncludeResolved**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Also returns Resolved items, limited to those resolved within the last -Days days.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Optional. How many days back -IncludeResolved looks for resolved items. Defaults to 2 server-side, at most 366.

 #### EXAMPLE 1
```powershell
Get-CIPPAlertResults -CustomerTenantID '<CustomerTenantID>'
```
 #### EXAMPLE 2
```powershell
Get-CIPPAlertResults -CustomerTenantID '<CustomerTenantID>' -IncludeResolved -Days 14
```

