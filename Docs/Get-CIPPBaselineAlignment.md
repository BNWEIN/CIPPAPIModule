# Get-CIPPBaselineAlignment
## SYNOPSIS
Gets baseline alignment data for a tenant, its run history, or the fleet-wide rollup.
## DESCRIPTION
Retrieves baseline alignment data via the CIPP API endpoint /api/ListBaselineAlignment, in one of three modes:
- Tenant (default): -CustomerTenantID returns the tenant payload (summary, resolved rows, stage states, deviation feed).
- History: -CustomerTenantID with -History returns the tenant's run events newest-first, filtered server-side by
  -Since, -Standard, -Outcome and -Mode. With -PageSize it returns one page plus Metadata.nextLink, which goes
  back in as -NextLink for the next, older page.
- ByStandard: -ByStandard returns the aggregate payload across tenants (fleet score, per-standard rollups,
  tenant summaries, trend, and the accepted/denied deviation list), optionally limited by -BaselineId and -Stage.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID). Not used with -ByStandard.

  ## **-History**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return the tenant's run events instead of the alignment payload.

  ## **-Standard**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
History filter: standard names, instance keys included (ConditionalAccessTemplate#<id>).

  ## **-Outcome**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
History filter: outcomes, for example Compliant, Drift, Remediated, Error, Conflict.

  ## **-Mode**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
History filter: event types. run, compare and oneoff are engine runs; triage, stage and delete are operator and system events.

  ## **-Since**
> ![Foo](https://img.shields.io/badge/Type-DateTime-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
History filter: only events at or after this time.

  ## **-PageSize**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
History: page size. The response then carries Metadata.nextLink for the next, older page.

  ## **-NextLink**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
History: paging cursor from the previous page's Metadata.nextLink.

  ## **-ByStandard**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return the aggregate payload across all tenants instead of one tenant.

  ## **-BaselineId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
ByStandard: limit the rollup to one baseline (GUID on Get-CIPPBaselines rows).

  ## **-Stage**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
ByStandard with -BaselineId: limit the rollup further to one stage (1-based stage number).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBaselineAlignment -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBaselineAlignment -CustomerTenantID 'contoso.onmicrosoft.com' -History -Outcome 'Drift', 'Remediated' -Mode 'run' -Since (Get-Date).AddDays(-7) -PageSize 50
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPBaselineAlignment -ByStandard -BaselineId '7c4d1d55-0a4f-4c1e-9b7e-2f3b0b8e6a11' -Stage 1
```
