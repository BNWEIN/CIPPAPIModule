# Get-CIPPCyberInsuranceReport
## SYNOPSIS
Gets the cyber insurance report for a tenant.
## DESCRIPTION
Retrieves the cyber insurance application questions CIPP can answer for one tenant via the CIPP API endpoint
/api/ListCyberInsuranceReport, each with its answer and supporting detail taken from the tenant's stored test
results, plus summary counts and the age of the underlying data. Needs a single tenant, AllTenants is refused.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to report on (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCyberInsuranceReport -CustomerTenantID 'contoso.onmicrosoft.com'
```
