# Get-CIPPDBCache
## SYNOPSIS
Retrieves cached tenant data from the CIPP reporting database (CippReportingDB).
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListDBCache.
# PARAMETERS

## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The cache collection to retrieve (e.g. Users, Groups, Mailboxes, Devices). Omit it, or pass '_availableTypes', to get the list of collections cached for the tenant. Pass '_shape' to get every collection's row count and fields.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query, or 'AllTenants'.

  ## **-CountsOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Returns one row per tenant per collection with only the record count and when it was last cached. Combine with -Type to restrict it to one collection.

  ## **-Select**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Top-level fields to keep on each record; everything else is dropped. A kept field keeps its entire subtree.

  ## **-Top**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Optional. Return at most this many records. For AllTenants this is a global cap across all tenants, unless -GroupBy Tenant is set, in which case it caps the records within each tenant.

  ## **-LatestOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Keeps only the newest record per tenant, ranked by -DateField (or an auto-detected date field).

  ## **-GroupBy**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. 'Tenant' returns one { Tenant, Count, Records } bucket per tenant instead of a flat list.

  ## **-DateField**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The record field -LatestOnly ranks by. Omit to auto-detect.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDBCache -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPDBCache -Type 'Users' -CustomerTenantID 'contoso.onmicrosoft.com' -Select 'id', 'displayName', 'userPrincipalName' -Top 10
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPDBCache -CustomerTenantID 'AllTenants' -CountsOnly
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPDBCache -Type 'SecureScore' -CustomerTenantID 'AllTenants' -LatestOnly -DateField 'createdDateTime' -GroupBy 'Tenant'
```

