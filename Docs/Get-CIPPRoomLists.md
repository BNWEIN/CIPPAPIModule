# Get-CIPPRoomLists
## SYNOPSIS
Retrieves room lists for a specific customer tenant.
## DESCRIPTION
The Get-CIPPRoomLists function retrieves room lists for a specific customer tenant by making a REST API call to the "/api/listroomlists" endpoint.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant.

  ## **-GroupID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Returns the details of one room list (identity, GUID or address) instead of the list of all room lists.

  ## **-Members**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Only with -GroupID. Includes the room list's members.

  ## **-Owners**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Only with -GroupID. Includes the room list's owners.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPRoomLists -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPRoomLists -CustomerTenantID "contoso.onmicrosoft.com" -GroupID "rooms@contoso.com" -Members -Owners
```

