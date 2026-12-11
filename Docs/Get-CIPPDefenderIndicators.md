# Get-CIPPDefenderIndicators
## SYNOPSIS
Lists the Microsoft Defender for Endpoint custom indicators of a tenant.
## DESCRIPTION
Retrieves the Defender for Endpoint custom indicators (file hashes, certificates, IP addresses, URLs and
domains) with their action via the CIPP API endpoint /api/ListDefenderIndicators. A single tenant is read live
from Defender unless -UseReportDB is set; AllTenants always reads the reporting database cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Serve a single tenant from the reporting database cache instead of live Defender.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDefenderIndicators -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPDefenderIndicators -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
```
