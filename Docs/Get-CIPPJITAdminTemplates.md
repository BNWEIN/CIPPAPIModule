# Get-CIPPJITAdminTemplates
## SYNOPSIS
Lists JIT Admin templates.
## DESCRIPTION
Lists Just-in-Time admin templates, saved settings for temporary admin role assignments, via the CIPP API
endpoint /api/ListJITAdminTemplates. Returns the templates stored for the tenant, plus the templates stored
for all tenants when -IncludeAllTenants is set.
# PARAMETERS

## **-IncludeAllTenants**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Also return the templates stored for all tenants. Without it only the tenant's own templates are returned.

  ## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the template with this GUID.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list templates for (domain or GUID). Use 'AllTenants' to list only the templates stored for all tenants.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPJITAdminTemplates -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPJITAdminTemplates -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeAllTenants -GUID '4efa8774-e77c-47b9-84d8-53e139b37b49'
```

