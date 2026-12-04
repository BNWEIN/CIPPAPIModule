# Add-CIPPDomain
## SYNOPSIS
Adds a domain to a tenant.
## DESCRIPTION
Adds an unverified custom domain to the tenant via the CIPP API endpoint /api/AddDomain.
Verify it afterwards with Invoke-CIPPDomainAction -Action verify once the DNS records are in place.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-Domain**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The domain name to add, for example contoso.com.

 #### EXAMPLE 1
```powershell
PS > Add-CIPPDomain -CustomerTenantID 'contoso.onmicrosoft.com' -Domain 'contoso.com'
```
