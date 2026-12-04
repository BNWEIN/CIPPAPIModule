# Set-CIPPDeviceExtensionAttribute
## SYNOPSIS
Sets or clears one extension attribute on an Entra device.
## DESCRIPTION
Patches extensionAttributes.extensionAttribute<N> on the device, via the CIPP API endpoint
/api/ExecSetDeviceExtensionAttribute. An empty or omitted -Value clears the attribute.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-DeviceID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The Entra device object id.

  ## **-Attribute**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Extension attribute number, 1 to 15.

  ## **-Value**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
New value. Empty or omitted clears the attribute.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPDeviceExtensionAttribute -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Attribute 1 -Value 'Kiosk'
```
 #### EXAMPLE 2
```powershell
PS > Set-CIPPDeviceExtensionAttribute -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Attribute 1
```
