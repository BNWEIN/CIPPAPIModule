# Get-CIPPRoleAssignments
## SYNOPSIS
Lists Entra directory role assignments with their PIM assignment type.
## DESCRIPTION
Returns one row per principal, role and scope showing whether the assignment is Permanent, Active (time-bound),
ActivatedFromEligible or Eligible, whether it is held directly or through a group, the scope and the role's PIM
policy summary, via the CIPP API endpoint /api/ListRoleAssignments. For a single tenant, roles nobody holds are
included as Unassigned rows unless -ExcludeUnassigned is set. AllTenants is served from the reporting cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants'.

  ## **-PrincipalId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to one principal (object id).

  ## **-RoleTemplateId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to one role template id.

  ## **-PermanentOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Only return permanent (active, no end date) assignments.

  ## **-ExcludeUnassigned**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Leave out the Unassigned rows for roles nobody holds (single tenant only).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPRoleAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -ExcludeUnassigned
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPRoleAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -PrincipalId '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -PermanentOnly
```
