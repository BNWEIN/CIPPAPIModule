# Get-CIPPDeviceNonCompliance
## SYNOPSIS
Lists the failing compliance settings on non-compliant Intune devices.
## DESCRIPTION
Retrieves cached failing compliance settings on non-compliant Intune managed devices, one row per device per
setting, from the NoncompliantDevicesAndSettingsV3 export in the CIPP reporting database, via the CIPP API
endpoint /api/ListDeviceNonCompliance. Each row carries the device's current compliance state. Always reads
the cache, so it is empty until the Intune report data has been synced.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDeviceNonCompliance -CustomerTenantID 'contoso.onmicrosoft.com'
```
