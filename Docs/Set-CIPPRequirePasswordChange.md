# Set-CIPPRequirePasswordChange
## SYNOPSIS
Requires a user to change their password at next sign-in.
## DESCRIPTION
Sets passwordProfile.forceChangePasswordNextSignIn on the user without resetting the password, via the CIPP API
endpoint /api/ExecRequirePasswordChange. Not supported for directory-synced users: the backend rejects them.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's object id or user principal name.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPRequirePasswordChange -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
```
