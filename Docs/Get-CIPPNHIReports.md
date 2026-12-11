# Get-CIPPNHIReports
## SYNOPSIS
Lists the stored Non-Human Identity (NHI) runs.
## DESCRIPTION
Calls the /api/ListNHIReports endpoint. Lists every stored NHI run (case id, app, status, level, evidence
level and score, the impact of the app's access, when it was extracted, who requested it) for a tenant,
or for every tenant. Runs are kept until deleted; this list never reads the result payloads.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The tenant to list runs for (domain or GUID). Optional, defaults to AllTenants server-side.

  ## **-ServicePrincipalId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Narrow the list to one app's run history (service principal object id).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPNHIReports
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPNHIReports -CustomerTenantID 'contoso.onmicrosoft.com' -ServicePrincipalId '2f1d3c4b-5a69-4e7d-8c9b-0a1b2c3d4e5f'
```
