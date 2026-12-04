# Move-CIPPUserOneDriveShortcuts
## SYNOPSIS
Moves a user's OneDrive root shortcuts into the Shortcuts folder.
## DESCRIPTION
Moves every OneDrive shortcut in the user's drive root that is not already under the Shortcuts folder into it,
or only the one given by -ItemID, via the CIPP API endpoint /api/ExecMigrateOneDriveShortCuts.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user whose OneDrive shortcuts to move.

  ## **-ItemID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Drive item id of one root shortcut to move. Omit to move all root shortcuts.

 #### EXAMPLE 1
```powershell
PS > Move-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com'
```
 #### EXAMPLE 2
```powershell
PS > Move-CIPPUserOneDriveShortcuts -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -ItemID '01ABCDEFGHIJKLMNOPQRSTUVWXYZ234567'
```
