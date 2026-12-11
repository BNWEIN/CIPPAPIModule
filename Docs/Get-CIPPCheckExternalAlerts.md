# Get-CIPPCheckExternalAlerts
## SYNOPSIS
Checks external alerts for CIPP extensions.
## DESCRIPTION
The Get-CIPPCheckExternalAlerts function checks for external alerts related to CIPP extensions.
This is used to monitor the health and status of configured extensions.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Returns only the alerts for this tenant (default domain). Omit it, or pass 'AllTenants', to return the alerts for every tenant.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCheckExternalAlerts
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCheckExternalAlerts -CustomerTenantID 'contoso.onmicrosoft.com'
```

