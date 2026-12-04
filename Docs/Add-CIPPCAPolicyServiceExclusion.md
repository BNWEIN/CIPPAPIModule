# Add-CIPPCAPolicyServiceExclusion
## SYNOPSIS
Adds the service provider exclusion to a Conditional Access policy.
## DESCRIPTION
Excludes service provider users (the partner that holds the tenant's GDAP relationship) from a
Conditional Access policy via the CIPP API endpoint /api/ExecCAServiceExclusion. The backend only changes
policies that target all users, all guests/external users or directory roles, and leaves a policy as-is
when its exclusion already covers the owning partner or all external tenants.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-PolicyId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
ID of the Conditional Access policy to update.

 #### EXAMPLE 1
```powershell
PS > Add-CIPPCAPolicyServiceExclusion -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '98765432-4321-4321-4321-ba0987654321'
```
