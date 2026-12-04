# Remove-CIPPAdministrativeUnit
## SYNOPSIS
Deletes an administrative unit.
## DESCRIPTION
Deletes an administrative unit, via the CIPP API endpoint /api/RemoveAdministrativeUnit. Its members are not
deleted, but every role assignment scoped to the unit stops applying. The unit can be restored from the Entra
recycle bin for 30 days.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID). AllTenants is rejected.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Object id of the administrative unit.

  ## **-DisplayName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Display name of the unit, used in the result message and log only.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPAdministrativeUnit -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -DisplayName 'Sales'
```
