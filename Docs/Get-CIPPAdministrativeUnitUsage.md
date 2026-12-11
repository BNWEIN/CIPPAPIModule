# Get-CIPPAdministrativeUnitUsage
## SYNOPSIS
Lists what an administrative unit is used for.
## DESCRIPTION
Lists the Entra role assignments scoped to an administrative unit (active and PIM eligible) and the Exchange
role assignments scoped to it, for admins and for apps (RBAC for Applications), via the CIPP API endpoint
/api/ListAdministrativeUnitUsage. Exchange is read best effort: when it cannot be read, only the Entra rows
are returned.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID). AllTenants is not supported.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Object id of the administrative unit.

  ## **-DisplayName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Display name of the unit, used to match Exchange assignments that report the unit by name.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAdministrativeUnitUsage -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11' -DisplayName 'Sales'
```
