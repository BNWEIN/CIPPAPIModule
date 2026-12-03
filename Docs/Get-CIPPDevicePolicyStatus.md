# Get-CIPPDevicePolicyStatus
## SYNOPSIS
Lists the policies applied to one Intune device and their status.
## DESCRIPTION
Retrieves the configuration, compliance and enrollment policies applied to one Intune managed device and their
status, using the same reports as the device page in Intune, via the CIPP API endpoint
/api/ListDevicePolicyStatus. The response is wrapped in Results. With -Report all, Results holds configuration,
compliance and enrollment plus an errors entry naming any report that failed.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-DeviceId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Intune managed device id (GUID).

  ## **-Report**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-all-Blue?color=5547a8)\
Which report to read: configuration, compliance, enrollment, or all for every report in one response. Defaults to all.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDevicePolicyStatus -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceId '3f1c2b4a-0000-0000-0000-000000000000'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPDevicePolicyStatus -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceId '3f1c2b4a-0000-0000-0000-000000000000' -Report compliance
```
