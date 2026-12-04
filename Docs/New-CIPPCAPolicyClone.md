# New-CIPPCAPolicyClone
## SYNOPSIS
Duplicates a Conditional Access policy within a tenant.
## DESCRIPTION
Creates a copy of an existing Conditional Access policy in the same tenant via the CIPP API endpoint
/api/AddCAPolicyClone.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the source policy lives in (domain or GUID); the copy is created in the same tenant.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
ID of the Conditional Access policy to duplicate.

  ## **-NewDisplayName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Display name for the new policy; must differ from every existing policy name in the tenant.

  ## **-State**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
State of the new policy: disabled, enabledForReportingButNotEnforced, enabled or sameAsSource. Defaults to disabled server-side.

 #### EXAMPLE 1
```powershell
PS > New-CIPPCAPolicyClone -CustomerTenantID 'contoso.onmicrosoft.com' -ID '98765432-4321-4321-4321-ba0987654321' -NewDisplayName 'Require MFA - copy'
```
 #### EXAMPLE 2
```powershell
PS > New-CIPPCAPolicyClone -CustomerTenantID 'contoso.onmicrosoft.com' -ID '98765432-4321-4321-4321-ba0987654321' -NewDisplayName 'Require MFA - report only' -State enabledForReportingButNotEnforced
```
