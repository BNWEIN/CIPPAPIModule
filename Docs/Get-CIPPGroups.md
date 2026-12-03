# Get-CIPPGroups
## SYNOPSIS
Retrieves information about CIPP groups.
## DESCRIPTION
The Get-CIPPGroups function retrieves information about CIPP groups based on the provided parameters. It can retrieve all groups for a specific tenant, group details for a specific group, group members for a specific group, or group owners for a specific group.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant for which to retrieve the groups.

  ## **-GroupID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the ID of the group for which to retrieve the information. If not provided, all groups for the specified tenant will be retrieved.

  ## **-Members**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Switch parameter. If specified, retrieves the members of the specified group.

  ## **-Owners**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Switch parameter. If specified, retrieves the owners of the specified group.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, retrieves the groups list from the CIPP report database cache instead of live Microsoft Graph data. Only applies to the list view (when no -GroupID, -Members, or -Owners is supplied). Use 'AllTenants' with this switch for cached cross-tenant data.

  ## **-GroupType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The type of the group named by -GroupID. Used to pick the owners lookup (Exchange for Distribution List and Mail-Enabled Security) and to add the Exchange settings (allowExternal, sendCopies, emailAddresses) to the group details. It does not filter the group list.

  ## **-SendPermissions**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Switch parameter. With -GroupID and a mail-enabled -GroupType, also returns who holds Send As and Send on Behalf on the group.

  ## **-ExpandMembers**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Switch parameter. List view only: expands each group's members inline (adds membersCsv). Takes precedence over -ExpandOwners.

  ## **-ExpandOwners**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Switch parameter. List view only: expands each group's owners inline (adds hasOwner). Ignored when -ExpandMembers is also set.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UseReportDB
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg"
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -Members
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -Owners
```
 #### EXAMPLE 6
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -GroupType "Distribution List" -Owners -SendPermissions
```
 #### EXAMPLE 7
```powershell
PS > Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -ExpandMembers
```

