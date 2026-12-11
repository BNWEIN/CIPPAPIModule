# Get-CIPPAdministrativeUnits
## SYNOPSIS
Lists the administrative units of a tenant.
## DESCRIPTION
Lists the administrative units of a tenant with their membership type, dynamic rule, visibility and whether
management is restricted to roles scoped to the unit, via the CIPP API endpoint /api/ListAdministrativeUnits.
Pass -ID to read one unit.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID). AllTenants is not supported.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Object id of one administrative unit; leave out to list them all.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAdministrativeUnits -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPAdministrativeUnits -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11'
```
