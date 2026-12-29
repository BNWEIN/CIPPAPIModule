# Set-CIPPTenantAlias
## SYNOPSIS
Sets the alias of a tenant in CIPP.
## DESCRIPTION
The Set-CIPPTenantAlias function sets the alias CIPP shows as the display name of a tenant.
The organization name in Microsoft 365 and the tenant's CIPP tenant groups are not changed.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant ID (GUID) of the tenant. A domain name is not accepted, as CIPP would lose the alias at the next tenant refresh.

  ## **-TenantAlias**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The alias to show for the tenant.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPTenantAlias -CustomerTenantID "12345678-1234-1234-1234-1234567890ab" -TenantAlias "Contoso, LLC"
```
