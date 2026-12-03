# Get-CIPPGDAPServicePrincipals
## SYNOPSIS
Lists service principals in a customer tenant owned by the partner or specified vendor tenant IDs, useful for identif.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListGDAPServicePrincipals.
# PARAMETERS

## **-VendorTenantIds**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Comma-separated vendor tenant IDs (GUIDs) whose apps to list. Only used with -OwnerType vendor.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query.

  ## **-OwnerType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Whose apps to list: 'partner' (apps owned by the configured partner tenants) or 'vendor' (apps owned by -VendorTenantIds). Defaults to 'partner' server-side.

  ## **-Top**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Page size of the Graph request (sent as $top). Defaults to 999 server-side. CIPP follows the paging, so it does not limit the number of service principals returned.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGDAPServicePrincipals -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
Get-CIPPGDAPServicePrincipals -CustomerTenantID 'contoso.onmicrosoft.com' -OwnerType vendor -VendorTenantIds '<VendorTenantId1>,<VendorTenantId2>' -Top 100
```

