# Get-CIPPLicenseChanges
## SYNOPSIS
Lists licence assignment changes for a tenant.
## DESCRIPTION
Retrieves one row per licence added to or removed from a user in the last 30 days, with who made the change
(a user or an app such as group-based licensing), read from the Entra directory audit log, via the CIPP API
endpoint /api/ListLicenseChanges. The live audit log needs Entra ID P1.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'. AllTenants always reads the report database cache.

  ## **-Totals**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return one row per licence with how many times it was added and removed and the users involved, instead of one row per change.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Serve from the reporting database cache instead of the live audit log.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPLicenseChanges -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPLicenseChanges -CustomerTenantID 'AllTenants' -Totals
```
