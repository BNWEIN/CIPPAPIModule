# Get-CIPPAppSignInActivity
## SYNOPSIS
Gets when a tenant's apps and their credentials last signed in.
## DESCRIPTION
Calls the /api/ListAppSignInActivity endpoint, which reads the CIPP DB caches of the Entra sign-in
activity reports (Entra ID P1). apps holds one entry per app that signed in, by appId (its last sign-in
of any kind, delegated and app-only); credentials holds one entry per secret or certificate that signed
in, by keyId. Each list says whether and when it was collected: measure idle time from then, not from now.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAppSignInActivity -CustomerTenantID 'contoso.onmicrosoft.com'
```
