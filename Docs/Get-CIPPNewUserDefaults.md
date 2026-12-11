# Get-CIPPNewUserDefaults
## SYNOPSIS
Lists new user default templates.
## DESCRIPTION
Lists the default templates for new user creation (default domain, usage location, licenses and so on) via
the CIPP API endpoint /api/ListNewUserDefaults. Returns the templates stored for the tenant, plus the
templates stored for all tenants when -IncludeAllTenants is set.
# PARAMETERS

## **-IncludeAllTenants**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Also return the templates stored for all tenants. Without it only the tenant's own templates are returned.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list templates for (domain or GUID). Use 'AllTenants' to list only the templates stored for all tenants.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the template with this GUID.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPNewUserDefaults -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPNewUserDefaults -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeAllTenants -ID '70f93ad2-40d3-45cd-acac-8b84e25680af'
```

