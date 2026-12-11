# Invoke-CIPPReprocessUserLicenses
## SYNOPSIS
Reprocesses a user's license assignments.
## DESCRIPTION
Triggers Graph reprocessLicenseAssignment for the user, via the CIPP API endpoint /api/ExecReprocessUserLicenses.
License assignment states update shortly after.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's object id or user principal name.

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The user's principal name, used in the result message and log only.

 #### EXAMPLE 1
```powershell
PS > Invoke-CIPPReprocessUserLicenses -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -UserPrincipalName 'user@contoso.com'
```
