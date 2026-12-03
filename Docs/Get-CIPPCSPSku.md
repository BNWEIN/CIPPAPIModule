# Get-CIPPCSPSku
## SYNOPSIS
Gets CSP SKU information.
## DESCRIPTION
The Get-CIPPCSPSku function retrieves Cloud Solution Provider (CSP) SKU information from CIPP.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

  ## **-CurrentSkuOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns the tenant's current CSP subscriptions instead of the SKU catalog.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCSPSku -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCSPSku -CustomerTenantID "12345678-1234-1234-1234-1234567890AB" -CurrentSkuOnly
```

