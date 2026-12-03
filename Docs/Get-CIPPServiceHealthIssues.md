# Get-CIPPServiceHealthIssues
## SYNOPSIS
Lists Microsoft 365 service health issues for a tenant.
## DESCRIPTION
Retrieves the incidents and advisories Microsoft has posted about service outages and degradations, with
their status, impact, affected services and timeline, via the CIPP API endpoint /api/ListServiceHealthIssues.
For AllTenants each issue is returned once with the tenants it affects (Tenants, TenantCount).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'.

  ## **-Open**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return only unresolved issues (open incidents and advisories).

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Serve from the reporting database cache instead of live Graph. Much faster, especially for AllTenants.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPServiceHealthIssues -CustomerTenantID 'contoso.onmicrosoft.com' -Open
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPServiceHealthIssues -CustomerTenantID 'AllTenants' -UseReportDB
```
