# Set-CIPPCloudManaged
## SYNOPSIS
Sets the source of authority of a user, group or contact.
## DESCRIPTION
Patches onPremisesSyncBehavior.isCloudManaged on a user, group or contact, via the CIPP API endpoint
/api/ExecSetCloudManaged. $true makes the object cloud-managed, $false hands it back to on-premises.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The object id of the user, group or contact.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The object type: User, Group or Contact.

  ## **-IsCloudManaged**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
$true for cloud-managed, $false for on-premises managed.

  ## **-DisplayName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Display name of the object, used in the result message and log only.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPCloudManaged -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Type 'User' -IsCloudManaged $true -DisplayName 'Jane Doe'
```
