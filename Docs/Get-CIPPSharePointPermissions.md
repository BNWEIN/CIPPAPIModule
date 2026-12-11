# Get-CIPPSharePointPermissions
## SYNOPSIS
Gets the SharePoint permissions report for a tenant.
## DESCRIPTION
Compiles the SharePoint permissions report from cached data via the CIPP API endpoint /api/ListSharePointPermissions:
the scan summary, oversharing signals (broad claims, external grants, direct Full Control, libraries with unique
permissions), chart datasets and the individual permission assignments. No live enumeration is performed; the
data comes from the SharePointPermissions cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to report on (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSharePointPermissions -CustomerTenantID 'contoso.onmicrosoft.com'
```
