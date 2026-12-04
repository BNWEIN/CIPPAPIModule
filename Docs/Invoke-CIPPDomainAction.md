# Invoke-CIPPDomainAction
## SYNOPSIS
Verifies, deletes or sets as default a domain in a tenant.
## DESCRIPTION
Runs a domain action against a tenant's domain via the CIPP API endpoint /api/ExecDomainAction.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-Domain**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The domain name to act on, for example contoso.com.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The action to run: verify (check the DNS verification record), delete (remove the domain from the tenant) or setDefault (make it the tenant's default domain).

 #### EXAMPLE 1
```powershell
PS > Invoke-CIPPDomainAction -CustomerTenantID 'contoso.onmicrosoft.com' -Domain 'contoso.com' -Action verify
```
