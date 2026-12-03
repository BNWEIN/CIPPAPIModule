# Get-CIPPGDAPRoles
## SYNOPSIS
Retrieves the list of GDAP roles.
## DESCRIPTION
The Get-CIPPGDAPRoles function retrieves the list of GDAP (Granular delegated Admin Privileges ) roles by making a REST API call to the "/api/ListGDAPRoles" endpoint.
# PARAMETERS

## **-Validate**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Checks each role mapping against its partner tenant security group and adds GroupStatus and GroupStatusMessage to every mapping. Read-only.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGDAPRoles
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGDAPRoles -Validate
```

