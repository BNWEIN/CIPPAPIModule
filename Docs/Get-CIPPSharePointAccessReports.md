# Get-CIPPSharePointAccessReports
## SYNOPSIS
Lists SharePoint Advanced Management access reports, or the rows of one.
## DESCRIPTION
Lists the SharePoint Advanced Management site permissions and user permissions reports generated in a
tenant, with their status, via the CIPP API endpoint /api/ListSharePointAccessReports. With -ReportId,
returns the rows of that completed report instead (counts only, no file or folder names). Needs SharePoint
Advanced Management in the tenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read reports from (domain or GUID). AllTenants is not supported.

  ## **-ReportId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
A completed report to return the rows of, instead of listing the reports.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSharePointAccessReports -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSharePointAccessReports -CustomerTenantID 'contoso.onmicrosoft.com' -ReportId '6b1f2c3d-4e5f-4a6b-8c7d-9e0f1a2b3c4d'
```
