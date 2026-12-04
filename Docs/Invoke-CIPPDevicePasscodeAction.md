# Invoke-CIPPDevicePasscodeAction
## SYNOPSIS
Resets or removes the passcode on an Intune managed device.
## DESCRIPTION
Runs a passcode action on an Intune managed device via the CIPP API endpoint ExecDevicePasscodeAction.
resetPasscode returns the new passcode when Intune generates one immediately, otherwise it is queued.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-DeviceID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The Intune managed device id.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
resetPasscode or removeDevicePasscode.

 #### EXAMPLE 1
```powershell
PS > Invoke-CIPPDevicePasscodeAction -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '98765432-4321-4321-4321-0987654321ba' -Action 'resetPasscode'
```
