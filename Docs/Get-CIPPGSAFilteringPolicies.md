# Get-CIPPGSAFilteringPolicies
## SYNOPSIS
Gets the Global Secure Access filtering policies of a tenant.
## DESCRIPTION
Calls the /api/ListGSAFilteringPolicies endpoint. Returns the tenant's filtering policies with their
rules, read live, and the names of the security profiles that link each one.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSAFilteringPolicies -CustomerTenantID 'contoso.onmicrosoft.com'
```
