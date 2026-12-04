# Invoke-CIPPDefenderMachineAction
## SYNOPSIS
Isolates, releases or antivirus scans a Defender device.
## DESCRIPTION
Sends one Microsoft Defender for Endpoint response action to one device via the CIPP API endpoint ExecDefenderMachineAction.
Returns Defender's action id and status. While another action of the same kind is in progress on the device,
Defender refuses the new one; check Get-CIPPDefenderMachineActions before sending it again.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
One tenant: its default domain or tenant id.

  ## **-MachineID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The device's Defender id (40 hexadecimal characters), as listed by Get-CIPPDefenderMachines.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Isolate, Release or Scan.

  ## **-IsolationType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Isolate only. Full (default server-side) cuts the device off the network except for Defender; Selective allows the limited connections Defender permits during selective isolation.

  ## **-ScanType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Scan only. Quick (default server-side) or Full.

  ## **-Comment**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional note, added to the action in Defender after the technician's name.

 #### EXAMPLE 1
```powershell
PS > Invoke-CIPPDefenderMachineAction -CustomerTenantID 'contoso.onmicrosoft.com' -MachineID '1e5bc9d7e413ddd7902c2932e418702b84d0cc07' -Action 'Isolate' -IsolationType 'Selective' -Comment 'Suspected compromise'
```
 #### EXAMPLE 2
```powershell
PS > Invoke-CIPPDefenderMachineAction -CustomerTenantID 'contoso.onmicrosoft.com' -MachineID '1e5bc9d7e413ddd7902c2932e418702b84d0cc07' -Action 'Scan' -ScanType 'Full'
```
