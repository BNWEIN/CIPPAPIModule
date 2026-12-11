# Set-CIPPGDAPAutoExtend
## SYNOPSIS
Enables auto-extend on a GDAP relationship.
## DESCRIPTION
Sets a GDAP relationship to auto-extend via the CIPP API endpoint /api/ExecAutoExtendGDAP.
# PARAMETERS

## **-GDAPID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
ID of the GDAP relationship (see Get-CIPPGDAPRelationships).

  ## **-PartnerTenantId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Multi-partner: the relationship's source partner tenant ID. Defaults to the primary partner server-side, also when the value is not a known partner tenant.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPGDAPAutoExtend -GDAPID '59a6b837-2c8d-4f91-93e1-746cd82b1e37-a9d8b5e2-73cf-41a5-8de7-134f62b0c6e9'
```
