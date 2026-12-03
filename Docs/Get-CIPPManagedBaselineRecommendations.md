# Get-CIPPManagedBaselineRecommendations
## SYNOPSIS
Lists the Managed Baselines recommendations for a tenant.
## DESCRIPTION
Retrieves the Managed Baselines recommendations that apply to one tenant from its last scan (the entries of
CyberDrain's list the tenant differs on), with the state of that scan in Metadata, via the CIPP API endpoint
/api/ListManagedBaselineRecommendations. Needs the Managed Baselines integration enabled and a single tenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-Draft**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return the baseline that Generate Baseline prepared instead, in the shape the baseline editor loads: one stage with the chosen standards, all with remediation off.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPManagedBaselineRecommendations -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPManagedBaselineRecommendations -CustomerTenantID 'contoso.onmicrosoft.com' -Draft
```
