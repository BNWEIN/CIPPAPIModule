# Get-CIPPStandards
## SYNOPSIS
Retrieves the CIPP standards for a specific customer tenant.
## DESCRIPTION
The Get-CIPPStandards function retrieves the CIPP standards for a specific customer tenant by making a REST API call to the "/api/liststandards" endpoint.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The ID of the customer tenant for which to retrieve the standards.

  ## **-ShowConsolidated**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns the consolidated list of standards that apply to the tenant (one row per standard, merged across templates) instead of the raw stored standards. Pass 'AllTenants' as CustomerTenantID for every tenant.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPStandards -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPStandards -CustomerTenantID "test.onmicrosoft.com"
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPStandards -CustomerTenantID "test.onmicrosoft.com" -ShowConsolidated
```

