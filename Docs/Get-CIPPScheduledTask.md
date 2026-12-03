# Get-CIPPScheduledTask
## SYNOPSIS
Gets scheduled tasks from CIPP.
## DESCRIPTION
The Get-CIPPScheduledTask function retrieves scheduled tasks from CIPP with optional filtering capabilities.
# PARAMETERS

## **-ShowHidden**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. If specified, includes hidden tasks in the results.

  ## **-Name**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Filter tasks by name.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Filter tasks by command type.

  ## **-Id**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Returns only the task with this ID. The other filters except CustomerTenantID are ignored.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Returns only tasks for this tenant (customer ID, default domain or initial domain).

  ## **-SearchTitle**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Filter tasks by name with wildcards (e.g. '*Vacation*').

  ## **-Reference**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Returns only tasks whose reference contains this text, case-insensitive (e.g. '[ID:1528]').

  ## **-TaskState**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Returns only tasks in these states (e.g. 'Planned', 'Running', 'Completed').

 #### EXAMPLE 1
```powershell
PS > Get-CIPPScheduledTask -Id '11111111-2222-3333-4444-555555555555'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPScheduledTask -CustomerTenantID 'contoso.onmicrosoft.com' -TaskState 'Planned', 'Running' -SearchTitle '*Vacation*' -Reference '[ID:1528]'
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPScheduledTask
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPScheduledTask -ShowHidden
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPScheduledTask -Name "Daily Backup" -Type "Backup"
```

