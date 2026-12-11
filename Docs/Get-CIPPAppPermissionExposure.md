# Get-CIPPAppPermissionExposure
## SYNOPSIS
Lists the apps holding permissions from CIPP's risky permissions catalog.
## DESCRIPTION
Calls the /api/ListAppPermissionExposure endpoint. Lists the service principals in one tenant holding
permissions from CIPP's risky permissions catalog, with a context-aware risk rating and the impact and
suspicion of each permission. Graph is read live unless -UseReportDB is given.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID). AllTenants is not supported, the report covers one tenant at a time.

  ## **-ServicePrincipalId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only this app's row (an empty list when it holds no catalogued permission).

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Read the CIPP reporting database cache instead of live Graph.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAppPermissionExposure -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPAppPermissionExposure -CustomerTenantID 'contoso.onmicrosoft.com' -ServicePrincipalId '2f1d3c4b-5a69-4e7d-8c9b-0a1b2c3d4e5f' -UseReportDB
```
