# Get-CIPPTenants
## SYNOPSIS
Retrieves a list of CIPP tenants.
## DESCRIPTION
The Get-CIPPTenants function retrieves a list of CIPP tenants based on the specified parameters. It makes a REST API call to the "/api/listtenants" endpoint and returns the result.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the ID of the customer tenant. This parameter is optional.

  ## **-Search**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Fuzzy, case-insensitive substring lookup across displayName, defaultDomainName, initialDomainName and customerId. Supports '*' wildcards. Use it when you don't know the exact domain.

  ## **-ClearCache**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Clears the tenant cache for the whole CIPP instance and queues a tenant refresh instead of returning the tenant list. Returns a Results message. Cannot be combined with -CustomerTenantID: the backend has no per-tenant cache clear.

  ## **-TenantsOnly**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Only used with -ClearCache. Pass $false to also clear all cached table data; when omitted, only the tenant list cache is cleared.

  ## **-TriggerRefresh**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Re-reads the tenant given in -CustomerTenantID, or queues a refresh of all tenants when omitted. Returns a Results message instead of the tenant list.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPTenants -Search "contoso"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPTenants -ClearCache
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPTenants -ClearCache -TenantsOnly $false
```

