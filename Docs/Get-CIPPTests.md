# Get-CIPPTests
## SYNOPSIS
Lists the test results of a tenant.
## DESCRIPTION
Lists the test results of a tenant via the CIPP API endpoint /api/ListTests, with pass/fail counts per test
type (Identity, Devices, Custom) and the tenant's Secure Score, MFA state and license data. -ReportID limits
the results to the tests of one report; -SummaryOnly returns only the counts.
# PARAMETERS

## **-ReportID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the tests that belong to this report, for example 'cis' (see the ListTestReports endpoint for the ids). An unknown id returns no test results.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list test results for (domain or GUID).

  ## **-SummaryOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Return only the per-type test counts (TenantFilter and TestCounts), without the individual results, Secure Score, MFA state or license data.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPTests -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPTests -CustomerTenantID 'contoso.onmicrosoft.com' -ReportID 'cis' -SummaryOnly
```

