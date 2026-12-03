# Get-CIPPGSASecurityProfiles
## SYNOPSIS
Gets the Global Secure Access security profiles of a tenant.
## DESCRIPTION
Calls the /api/ListGSASecurityProfiles endpoint. Returns the tenant's security profiles, read live,
with the filtering policies each one links and the Conditional Access policies that apply it.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSASecurityProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
```
