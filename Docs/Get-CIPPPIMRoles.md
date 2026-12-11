# Get-CIPPPIMRoles
## SYNOPSIS
Lists Entra directory roles with their PIM assignment breakdown.
## DESCRIPTION
Returns one row per role (per tenant for AllTenants) with the role's definition, how many principals hold it
permanently, eligibly or time-bound, the role's PIM policy summary, a Members list and the full assignment rows,
via the CIPP API endpoint /api/ListPIMRoles. Roles nobody holds are included for a single tenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants' (always served from the reporting database cache).

  ## **-RoleTemplateId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to one role template id.

  ## **-PrincipalId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Restrict to the roles one principal (object id) holds.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Read a single tenant from the reporting database cache instead of live Graph.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPPIMRoles -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPPIMRoles -CustomerTenantID 'contoso.onmicrosoft.com' -RoleTemplateId '62e90394-69f5-4237-9190-012177145e10'
```
