# Get-CIPPLicenseRecommendations
## SYNOPSIS
Gets the license recommendation report for a tenant.
## DESCRIPTION
Retrieves the license recommendation report via the CIPP API endpoint /api/ListLicenseRecommendations: the
waste tiers from the license optimization report plus evidence-based downgrade targets (from 90-day usage
reports against the license catalog), consolidation and protection upgrades, and the recommended
annual/monthly commitment split per SKU. Needs a single tenant, AllTenants is refused.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to report on (domain or GUID).

  ## **-Currency**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Currency the money figures are resolved in (ISO code); defaults to USD server-side.

  ## **-InactiveDays**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Sign-in / activity age in days past which a user counts as inactive; defaults to 90 server-side.

  ## **-TenureMonths**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Months a seat must have been assigned to count as stable for an annual commitment; defaults to 6 server-side.

  ## **-RecommendDowngrades**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Include downgrade recommendations; on by default server-side.

  ## **-RecommendUpgrades**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Include consolidation and protection upgrade recommendations; on by default server-side.

  ## **-RecommendTerms**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Include the annual/monthly commitment recommendation; on by default server-side.

  ## **-ProtectSecurityFeatures**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Keep users on SKUs whose security features they rely on when recommending downgrades; on by default server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPLicenseRecommendations -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPLicenseRecommendations -CustomerTenantID 'contoso.onmicrosoft.com' -Currency 'EUR' -InactiveDays 60 -RecommendUpgrades $false
```
