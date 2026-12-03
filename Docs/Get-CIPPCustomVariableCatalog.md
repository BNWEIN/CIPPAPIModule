# Get-CIPPCustomVariableCatalog
## SYNOPSIS
Lists custom variables configured in CIPP for use in templates and automation.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListCustomVariables.
# PARAMETERS

## **-IncludeSystem**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
The IncludeSystem value sent to the CIPP API.

  ## **-ExcludeGlobalReserved**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
The ExcludeGlobalReserved value sent to the CIPP API.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The customer tenant domain or GUID to query; adds that tenant's variables, which override global ones. Omit it to get only the reserved and global variables.

  ## **-AllTenants**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Also lists the names of tenant-specific variables from every tenant you can access, without their values (as used when editing templates).

 #### EXAMPLE 1
```powershell
Get-CIPPCustomVariableCatalog -IncludeSystem '<IncludeSystem>' -ExcludeGlobalReserved '<ExcludeGlobalReserved>' -CustomerTenantID '<CustomerTenantID>'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCustomVariableCatalog -AllTenants
```

