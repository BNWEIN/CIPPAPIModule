# Remove-CIPPUserOneDriveShortcut
## SYNOPSIS
Removes one OneDrive shortcut from a user's drive.
## DESCRIPTION
Deletes the shortcut drive item from the user's OneDrive, via the CIPP API endpoint /api/ExecRemoveOneDriveShortCut.
The shared folder it points to is not affected.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user whose OneDrive holds the shortcut.

  ## **-ItemID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Drive item id of the shortcut (see Get-CIPPUserOneDriveShortcuts). The backend deletes whatever drive item this id points to without checking that it is a shortcut, so only pass ids taken from that list.

  ## **-Name**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the shortcut, used in the result message and log only.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPUserOneDriveShortcut -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -ItemID '01ABCDEFGHIJKLMNOPQRSTUVWXYZ234567' -Name 'Finance'
```
