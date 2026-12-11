# Get-CIPPGDAPRelationships
## SYNOPSIS
Lists GDAP delegated admin relationships with customer tenants, with optional filtering by relationship ID or OData f.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListGDAPRelationships.
# PARAMETERS

## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The relationship ID to return. Returns that single relationship instead of the list.

  ## **-Filter**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
OData filter applied to the relationship list (sent as $filter), for example "status eq 'active'".

  ## **-Top**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Page size of the Graph request (sent as $top). Defaults to 300 server-side. CIPP follows the paging, so it does not limit the number of relationships returned.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGDAPRelationships
```
 #### EXAMPLE 2
```powershell
Get-CIPPGDAPRelationships -ID '<ID>'
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPGDAPRelationships -Filter "status eq 'active'" -Top 50
```

