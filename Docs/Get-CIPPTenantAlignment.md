# Get-CIPPTenantAlignment
## SYNOPSIS
Retrieves tenant alignment scores for applied standards.
## DESCRIPTION
The Get-CIPPTenantAlignment function retrieves alignment scores that indicate how well tenants are aligned 
with the applied standards. This includes alignment scores, license missing percentages, and combined scores.
# PARAMETERS

## **-Granular**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns one row per tenant per standard (compliance status, current and expected value) instead of one row per tenant per template.

  ## **-Summary**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns only the estate roll-up: overall average, score buckets, the lowest-scoring tenants and pending-deviation totals. Overrides Granular.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPTenantAlignment
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPTenantAlignment -Granular
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPTenantAlignment -Summary
```

