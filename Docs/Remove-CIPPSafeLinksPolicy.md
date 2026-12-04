# Remove-CIPPSafeLinksPolicy
## SYNOPSIS
Deletes a Safe Links rule and/or its policy.
## DESCRIPTION
Deletes a Safe Links rule (Remove-SafeLinksRule) and/or a Safe Links policy (Remove-SafeLinksPolicy) via the CIPP API endpoint /api/ExecDeleteSafeLinksPolicy. Whichever name is omitted is skipped server-side; supply at least one.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-PolicyName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the Safe Links policy to delete.

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the Safe Links rule to delete.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPSafeLinksPolicy -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Contoso Safe Links' -PolicyName 'Contoso Safe Links'
```
