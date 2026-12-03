# Get-CIPPSecureScoreReport
## SYNOPSIS
Gets the cached Microsoft Secure Score report.
## DESCRIPTION
Retrieves the latest Microsoft Secure Score per tenant from the CIPP reporting database via the CIPP API
endpoint /api/ListSecureScoreReport, with no live Graph calls. With -ControlName it returns one tenant's
cached control profile instead of the report.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants' for every tenant the caller can see.

  ## **-IncludeHistory**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Each tenant also carries a History array of the retained daily scores (date / score / percentage).

  ## **-IncludeControls**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Each tenant also carries its per-control scores and states as Controls, and the response adds a Catalog of shared control metadata.

  ## **-ControlName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
A Secure Score control id (for example 'MFARegistrationV2'). Returns that tenant's cached control profile (description, remediation, state history) instead of the report. Needs a single tenant.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSecureScoreReport -CustomerTenantID 'AllTenants'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSecureScoreReport -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeHistory -IncludeControls
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPSecureScoreReport -CustomerTenantID 'contoso.onmicrosoft.com' -ControlName 'MFARegistrationV2'
```
