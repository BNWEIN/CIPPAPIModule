# Set-CIPPDefaultMFAMethod
## SYNOPSIS
Sets the default MFA method a user is prompted with.
## DESCRIPTION
Patches the user's signInPreferences.userPreferredMethodForSecondaryAuthentication, via the CIPP API endpoint
/api/ExecSetDefaultMFAMethod. Ignored at sign-in while system-preferred MFA is enabled for the user.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's object id or user principal name.

  ## **-MethodType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The default second factor: push, oath, voiceMobile, voiceAlternateMobile, voiceOffice or sms.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPDefaultMFAMethod -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com' -MethodType 'push'
```
