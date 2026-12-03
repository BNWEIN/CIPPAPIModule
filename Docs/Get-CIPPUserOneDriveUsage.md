# Get-CIPPUserOneDriveUsage
## SYNOPSIS
Gets the OneDrive storage usage of one user.
## DESCRIPTION
Returns the storage used, the storage quota and the web address of one user's OneDrive, via the CIPP API
endpoint /api/ListUserOneDriveUsage. The API answers 404 when the user has no OneDrive.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's object ID or user principal name.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPUserOneDriveUsage -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
```
