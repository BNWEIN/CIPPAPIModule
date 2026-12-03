# Get-CIPPLicensePricing
## SYNOPSIS
Lists the resolved monthly price for every known license SKU.
## DESCRIPTION
Retrieves license prices via the CIPP API endpoint /api/ListLicensePricing: MSP price overrides merged over
the shipped MSRP estimates. Each row carries a Source of Override, Estimate or Unknown, and the response also
lists the currencies present in the price data. Not tenant-scoped.
# PARAMETERS

## **-Currency**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Currency to resolve prices in (ISO code); defaults to USD server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPLicensePricing
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPLicensePricing -Currency 'EUR'
```
