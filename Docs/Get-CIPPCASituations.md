# Get-CIPPCASituations
## SYNOPSIS
Evaluates predefined sign-in situations against a tenant's Conditional Access.
## DESCRIPTION
Calls the /api/ListCASituations endpoint. Evaluates every predefined sign-in situation (admin, user and
guest personas under unmanaged devices, foreign locations, legacy clients, device-code flow, risk levels
and more) live against the tenant's Conditional Access through the What If API, and names the control
missing wherever a sign-in gets through.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to evaluate (domain or GUID). AllTenants is not supported.

  ## **-AdminUserId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Object id of the account to sign in as for the admin persona. Picked from the cached users when omitted.

  ## **-UserUserId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Object id of the account to sign in as for the user persona. Picked from the cached users when omitted.

  ## **-GuestUserId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Object id of the account to sign in as for the guest persona. Picked from the cached users when omitted.

  ## **-Country**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Two-letter country code the foreign-country sign-ins come from. Defaults to RU server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCASituations -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCASituations -CustomerTenantID 'contoso.onmicrosoft.com' -AdminUserId '6f1e2d3c-4b5a-6978-8a9b-0c1d2e3f4a5b' -Country 'BR'
```
