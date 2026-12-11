# Get-CIPPActiveSyncDevices
## SYNOPSIS
Lists all ActiveSync mobile devices registered across Exchange Online mailboxes in a tenant.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListActiveSyncDevices.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query. 'AllTenants' always reads the report database cache.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Retrieves the devices from the CIPP report database cache instead of live Exchange Online data.

 #### EXAMPLE 1
```powershell
Get-CIPPActiveSyncDevices -CustomerTenantID '<CustomerTenantID>'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPActiveSyncDevices -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
```

