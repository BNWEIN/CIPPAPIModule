# Get-CIPPTestResultsTenants
## SYNOPSIS
ListTestResultsTenants.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListTestResultsTenants.
# PARAMETERS

## **-Category**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to a single category (the framework/area name a test belongs to).

  ## **-TestType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to a single test type: Identity, Devices or Custom.

  ## **-Status**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Narrow the scan to these statuses (comma-separated): Passed, Failed, Investigate, Skipped, Informational and Unlicensed.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more tenant domains to report on (comma-separated). Omit, or pass 'AllTenants', to query every tenant you may see.

  ## **-Risk**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to a single risk level: High, Medium or Low.

  ## **-TestID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more test IDs (comma-separated), e.g. 'CustomScript-<guid>'.

  ## **-SummaryOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Leaves out the large ResultMarkdown/ResultDataJson fields for a lighter read.

  ## **-RowStatus**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return rows only for these statuses (comma-separated), while still counting every status the filters match.

  ## **-IncludeCounts**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Also return aggregate counts (per status, high-risk failures, distinct tenants). The response becomes { Results, Counts }.

  ## **-CountsOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return only the aggregate counts with no rows. Implies IncludeCounts.

 #### EXAMPLE 1
```powershell
Get-CIPPTestResultsTenants -Category '<Category>' -TestType '<TestType>' -Status '<Status>' -CustomerTenantID '<CustomerTenantID>' -Risk '<Risk>' -TestID '<TestID>'
```
 #### EXAMPLE 2
```powershell
Get-CIPPTestResultsTenants -TestID 'CustomScript-<guid>' -SummaryOnly -RowStatus 'Failed' -IncludeCounts

Returns the failed rows of one test across every tenant you may see, without the large result fields, plus counts for every status.
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPTestResultsTenants -CustomerTenantID 'contoso.onmicrosoft.com,fabrikam.onmicrosoft.com' -CountsOnly

Returns only the aggregate counts for two tenants.
```

