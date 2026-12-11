# Get-CIPPCAGapAnalysis
## SYNOPSIS
Gets the Conditional Access gap analysis for a tenant.
## DESCRIPTION
Calls the /api/ListCAGapAnalysis endpoint. Builds the Conditional Access gap analysis for one tenant
from the cached policies: findings, the persona-by-control coverage matrix and the 1 to 10 posture
score. licensed is false when the tenant lacks the Entra licence, analysisError holds a failure.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to analyse (domain or GUID). AllTenants is not supported.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCAGapAnalysis -CustomerTenantID 'contoso.onmicrosoft.com'
```
