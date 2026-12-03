# Get-CIPPGeneratedReports
## SYNOPSIS
Lists generated reports from the CIPP Report Builder, filterable by tenant or report GUID.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListGeneratedReports.
# PARAMETERS

## **-ReportGUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Returns one report, including its blocks and settings. The tenant is ignored when this is set.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The customer tenant domain or GUID to list reports for. Omit it to list the reports of every tenant.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGeneratedReports
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGeneratedReports -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 3
```powershell
Get-CIPPGeneratedReports -ReportGUID '<ReportGUID>'
```

