# Get-CIPPDefenderState
## SYNOPSIS
Retrieves the Defender state for a specific customer.
## DESCRIPTION
The Get-CIPPDefenderState function retrieves the Defender state for a specific customer identified by their tenant ID.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the tenant (domain or GUID) of the customer for whom the Defender state needs to be retrieved.

  ## **-DeviceID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Intune managed device ID to retrieve the Defender state for. Optional, all managed devices are returned when omitted.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDefenderState -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPDefenderState -CustomerTenantID "contoso.onmicrosoft.com" -DeviceID "0b7c2a3e-1d4f-4e5a-9b6c-7d8e9f0a1b2c"
```

