# Get-CIPPUserOneDriveShortcuts
## SYNOPSIS
Lists the OneDrive shortcuts of one user.
## DESCRIPTION
Lists OneDrive remoteItem shortcuts for a user from the drive root and the Shortcuts folder, via the CIPP API
endpoint /api/ListUserOneDriveShortcuts. Give -UserPrincipalName or -UserID (at least one): the backend resolves
the user principal name from the id when only the id is given.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The user's principal name. Either this or -UserID is required.

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The user's object id. Either this or -UserPrincipalName is required.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90'
```
