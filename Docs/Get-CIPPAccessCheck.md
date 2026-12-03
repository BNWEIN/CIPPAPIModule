# Get-CIPPAccessCheck
## SYNOPSIS
Runs or reads one of CIPP's access checks (permissions, tenant access or GDAP).
## DESCRIPTION
The Get-CIPPAccessCheck function calls the "/api/ExecAccessChecks" endpoint. Type selects the check: 'Permissions' verifies the SAM application's Graph permissions, 'Tenants' lists the cached access check result per tenant, and 'GDAP' inspects the GDAP relationships and role mappings.
Results are cached for an hour and served from cache by default. Use -SkipCache to trigger a fresh run; the response then only acknowledges the run, so call again without -SkipCache to read the updated results.
# PARAMETERS

## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The check to run or read: Permissions, Tenants or GDAP.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. For the 'Tenants' check, returns only this tenant's cached result (customer ID or default domain). Combine with -SkipCache to re-check that one tenant.

  ## **-SkipCache**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Triggers a fresh run of the check instead of serving the cached result.

  ## **-PartnerTenantId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Multi-partner setups: the configured partner tenant ID (GUID) to run the check as. Defaults to the primary partner tenant server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAccessCheck -Type 'Tenants' -CustomerTenantID "87654321-4321-4321-4321-0987654321BA"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPAccessCheck -Type 'Tenants' -CustomerTenantID "87654321-4321-4321-4321-0987654321BA" -SkipCache
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPAccessCheck -Type 'Permissions'
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPAccessCheck -Type 'GDAP' -PartnerTenantId "11111111-2222-3333-4444-555555555555"
```

