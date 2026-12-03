# Get-CIPPDefenderMachines
## SYNOPSIS
Lists the cached Microsoft Defender for Endpoint device inventory.
## DESCRIPTION
Retrieves the cached Defender for Endpoint device inventory for a tenant, including devices onboarded without
Intune: sensor health, onboarding status, risk and exposure, last report time and antivirus health, via the CIPP
API endpoint /api/ListDefenderMachines. Always reads the reporting database cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDefenderMachines -CustomerTenantID 'contoso.onmicrosoft.com'
```
