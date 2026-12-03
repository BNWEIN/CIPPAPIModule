# Get-CIPPCAPolicyCoverage
## SYNOPSIS
Resolves which users a Conditional Access policy covers.
## DESCRIPTION
Calls the /api/ListCAPolicyCoverage endpoint. Resolves identity assignment coverage for a single
Conditional Access policy: which users are touched by includes or exclusions, their net status
(covered or excluded), and why (users, transitive groups, roles, guests, special tokens). Does not
evaluate apps, locations, or sign-in what-if conditions.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the policy lives in (domain or GUID).

  ## **-PolicyId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Id of the Conditional Access policy.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCAPolicyCoverage -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '0b1c2d3e-4f5a-6b7c-8d9e-0f1a2b3c4d5e'
```
