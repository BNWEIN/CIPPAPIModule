# Get-CIPPDefenderMachineActions
## SYNOPSIS
Lists the Defender isolation and antivirus scan history of one device.
## DESCRIPTION
Reads up to 50 isolate, release and antivirus scan actions for one Microsoft Defender for Endpoint device live
from Defender, newest first, via the CIPP API endpoint /api/ListDefenderMachineActions.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID). AllTenants is not accepted.

  ## **-MachineId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The device's Defender id (40 hexadecimal characters), as listed by Get-CIPPDefenderMachines.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDefenderMachineActions -CustomerTenantID 'contoso.onmicrosoft.com' -MachineId '1e5bc9d7e413ddd7902c2932e418702b84d0cc07'
```
