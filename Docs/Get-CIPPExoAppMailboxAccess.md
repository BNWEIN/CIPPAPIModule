# Get-CIPPExoAppMailboxAccess
## SYNOPSIS
Lists the mailbox access Exchange gives apps across a tenant.
## DESCRIPTION
Calls the /api/ListExoAppMailboxAccess endpoint, by Type:
Roles: every Exchange RBAC for Applications role assignment, with the app, the scope and the role's
impact and suspicion from the risky permissions catalog.
Policies: every application access policy, once per policy, with the apps it names ('*' is every app).
Scopes: every management scope, with how many app and other role assignments use it.
AvailableRoles: the Application roles that can be assigned, with their impact from the catalog.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID). AllTenants is not supported.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Which list to return: Roles, Policies, Scopes or AvailableRoles. The backend rejects any other value.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPExoAppMailboxAccess -CustomerTenantID 'contoso.onmicrosoft.com' -Type Roles
```
