# Get-CIPPAdministrativeUnitMembers
## SYNOPSIS
Lists the members of an administrative unit.
## DESCRIPTION
Lists the users, groups and devices in an administrative unit, via the CIPP API endpoint
/api/ListAdministrativeUnitMembers.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID). AllTenants is not supported.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Object id of the administrative unit.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAdministrativeUnitMembers -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11'
```
