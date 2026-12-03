# Get-CIPPCAPolicyImpact
## SYNOPSIS
Shows how a Conditional Access policy was evaluated against recent sign-ins.
## DESCRIPTION
Calls the /api/ListCAPolicyImpact endpoint, like the Entra portal's Policy impact view: interactive
sign-ins per UTC day split by the policy's result (success, failure, not applied and the report-only
equivalents), totals for the window, and a capped sample of sign-ins per day where the policy's
controls were not met.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the policy lives in (domain or GUID).

  ## **-PolicyId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Id of the Conditional Access policy.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
The window in days: 1, 7 or 30. Defaults to 7 server-side.

  ## **-Segment**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Return only one 10-day segment of the window, counted from 0. Only a 30 day window has more than one segment (0 to 2), so 1 and 2 need -Days 30.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCAPolicyImpact -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCAPolicyImpact -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e' -Days 30 -Segment 1
```
