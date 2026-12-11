# Get-CIPPDetectedAppDevices
## SYNOPSIS
Lists Intune-managed devices that have a specific detected application installed, identified by App ID.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListDetectedAppDevices.
# PARAMETERS

## **-AppID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The AppID value sent to the CIPP API.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, reads the device list from the DetectedApps cache in the CIPP report database instead of live Microsoft Graph data. AppID is then the id from the cached Get-CIPPDetectedApps -UseReportDB rows.

 #### EXAMPLE 1
```powershell
Get-CIPPDetectedAppDevices -AppID '<AppID>' -CustomerTenantID '<CustomerTenantID>'
```
 #### EXAMPLE 2
```powershell
Get-CIPPDetectedAppDevices -AppID '<AppID>' -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
```

