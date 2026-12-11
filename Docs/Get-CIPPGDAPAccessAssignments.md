# Get-CIPPGDAPAccessAssignments
## SYNOPSIS
Retrieves GDAP access assignments for a specific customer.
## DESCRIPTION
The Get-CIPPGDAPAccessAssignments function retrieves GDAP access assignments for a specific customer identified by their tenant ID.
# PARAMETERS

## **-Id**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the GDAP relationship whose access assignments to retrieve.

  ## **-PartnerTenantId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Multi-partner setups: the configured partner tenant ID that owns the relationship. Defaults to the primary partner tenant server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGDAPAccessAssignments -Id "12345"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGDAPAccessAssignments -Id "12345" -PartnerTenantId "11111111-2222-3333-4444-555555555555"
```

