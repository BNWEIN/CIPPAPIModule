# Remove-CIPPCrossTenantPartner
## SYNOPSIS
Removes a partner organisation from a tenant's cross-tenant access settings.
## DESCRIPTION
Deletes the partner-specific cross-tenant access configuration via the CIPP API endpoint
/api/RemoveCrossTenantPartner, so the tenant's default settings apply to that organisation again.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-PartnerTenantId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Tenant ID of the partner organisation to remove.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPCrossTenantPartner -CustomerTenantID 'contoso.onmicrosoft.com' -PartnerTenantId '12345678-1234-1234-1234-1234567890ab'
```
