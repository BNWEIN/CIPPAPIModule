# Get-CIPPCrossTenantAccess
## SYNOPSIS
Lists a tenant's cross-tenant access settings.
## DESCRIPTION
Calls the /api/ListCrossTenantAccess endpoint. Returns the default settings (isDefault) and each partner
organisation with its own settings. Graph is read live unless -UseReportDB is given or the tenant is
AllTenants, which always reads the reporting database cache. Cached reads return the first page of the
cache (up to 5000 rows), which covers every row except on very large AllTenants reports.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or AllTenants.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Read the CIPP reporting database cache instead of live Graph. A tenant with nothing cached returns a 404 asking to sync the data first.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCrossTenantAccess -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCrossTenantAccess -CustomerTenantID 'AllTenants'
```
