# Set-CIPPOneDriveSharing
## SYNOPSIS
Sets the external sharing level of a user's OneDrive.
## DESCRIPTION
The Set-CIPPOneDriveSharing function sets the SharingCapability of a user's OneDrive site in the specified customer tenant, via the CIPP API endpoint /api/ExecSetOneDriveSharing.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the user belongs to (domain or GUID). This parameter is mandatory.

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user whose OneDrive is changed. This parameter is mandatory.

  ## **-SharingCapability**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The sharing level to set: Disabled, ExternalUserSharingOnly, ExternalUserAndGuestSharing or ExistingExternalUserSharingOnly. This parameter is mandatory.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPOneDriveSharing -CustomerTenantID "contoso.onmicrosoft.com" -UserPrincipalName "user@contoso.com" -SharingCapability "Disabled"

Disables external sharing on the OneDrive of user@contoso.com.
```
