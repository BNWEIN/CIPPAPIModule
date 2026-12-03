# Get-CIPPHistoricalSearches
## SYNOPSIS
Lists Exchange Online historical searches of a tenant.
## DESCRIPTION
Calls /api/ListHistoricalSearches (Get-HistoricalSearch): the async message trace/report jobs
submitted in the last 10 days, newest first. Read only, it does not start a search.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

  ## **-JobId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the search with this job id.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPHistoricalSearches -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPHistoricalSearches -CustomerTenantID 'contoso.onmicrosoft.com' -JobId '2b4f8c1e-0d7a-4c5e-9f3b-6a1d2e3f4a5b'
```
