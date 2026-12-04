# Remove-CIPPDefenderIndicator
## SYNOPSIS
Removes Defender custom indicators from a tenant.
## DESCRIPTION
Removes up to 500 Microsoft Defender for Endpoint custom indicators from one tenant by their Defender ids,
via the CIPP API endpoint RemoveDefenderIndicator. Ids that no longer exist are treated as removed, so a retry is safe.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
One tenant: its default domain or tenant id.

  ## **-IndicatorIDs**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The Defender ids of the indicators to remove, as listed by Get-CIPPDefenderIndicators. The endpoint accepts up to 500 distinct ids.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPDefenderIndicator -CustomerTenantID 'contoso.onmicrosoft.com' -IndicatorIDs '1', '2'
```
