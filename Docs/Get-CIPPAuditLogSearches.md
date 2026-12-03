# Get-CIPPAuditLogSearches
## SYNOPSIS
Retrieves audit log searches for a specific customer.
## DESCRIPTION
The Get-CIPPAuditLogSearches function retrieves audit log searches for a specific customer identified by their tenant ID.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant ID of the customer for whom to retrieve the audit log searches.

  ## **-SearchId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The ID of the search to retrieve results for. Used with -Type 'SearchResults'.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
The number of days of CIPP's own audit log searches to list. Only applies when Type is omitted; defaults to 1 server-side.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
What to retrieve: 'Searches' lists the tenant's Microsoft 365 audit log searches, 'SearchResults' returns the results of the search given by -SearchId. Omit it to list the audit log searches CIPP ran in the last -Days days.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Days 7
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Type "Searches"
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -SearchId "12345" -Type "SearchResults"
```

