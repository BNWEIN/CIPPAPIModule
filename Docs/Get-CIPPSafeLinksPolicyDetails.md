# Get-CIPPSafeLinksPolicyDetails
## SYNOPSIS
Gets the details of a Safe Links policy and/or rule.
## DESCRIPTION
Gets a Safe Links policy (Get-SafeLinksPolicy) and/or rule (Get-SafeLinksRule) from Exchange Online via the
CIPP API endpoint /api/ListSafeLinksPolicyDetails. Give -PolicyName, -RuleName or both; the API rejects a
call with neither.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the policy lives in (domain or GUID).

  ## **-PolicyName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the Safe Links policy to return.

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the Safe Links rule to return.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSafeLinksPolicyDetails -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyName 'Built-In Protection Policy'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSafeLinksPolicyDetails -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyName 'Staff policy' -RuleName 'Staff rule'
```

