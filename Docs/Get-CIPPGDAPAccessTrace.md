# Get-CIPPGDAPAccessTrace
## SYNOPSIS
Traces a partner user's GDAP access to a customer tenant.
## DESCRIPTION
Traces, for each of the 15 standard GDAP roles, whether a user in the partner tenant reaches the customer
tenant through an active GDAP relationship, a mapped security group and (nested) group membership, via the
CIPP API endpoint /api/ExecGDAPTrace. Read-only: it queries the partner tenant's GDAP relationships, access
assignments and group memberships. Returns the roles, relationships and a summary of roles with access,
roles assigned without access and roles missing from every relationship.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant to trace access to (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user in the partner tenant whose access is traced (UPN or object id), usually the CIPP SAM user.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGDAPAccessTrace -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'cipp-sam@partner.com'
```
