# Get-CIPPGroupUsage
## SYNOPSIS
Lists where each Entra group is used.
## DESCRIPTION
Compiles where each Entra group is used (Conditional Access, Intune assignments, group-based licensing, Teams,
nested groups, Entra roles, enterprise applications, Exchange transport rules), via the CIPP API endpoint
/api/ListGroupUsage. Always served from the CIPP reporting database cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants'.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGroupUsage -CustomerTenantID 'contoso.onmicrosoft.com'
```
