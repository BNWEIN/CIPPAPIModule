# Get-CIPPBECReports
## SYNOPSIS
Lists stored Business Email Compromise (BEC) runs.
## DESCRIPTION
Lists every stored BEC run (case id, user, status, threat level and score, when it was extracted, who requested
it) for a tenant, or for every tenant with 'AllTenants', via the CIPP API endpoint /api/ListBECReports.
Optionally narrowed to one user.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants'.

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Narrow the list to one user's run history (user object id).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBECReports -CustomerTenantID 'AllTenants'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBECReports -CustomerTenantID 'contoso.onmicrosoft.com' -UserID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90'
```
