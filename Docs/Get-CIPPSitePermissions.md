# Get-CIPPSitePermissions
## SYNOPSIS
Lists the permissions of a SharePoint site or document library.
## DESCRIPTION
Lists the inheritance state and every role assignment of a SharePoint scope via the CIPP API endpoint
/api/ListSitePermissions, one row per principal and permission level. Limited Access assignments are
returned but flagged as system managed.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant that owns the site (domain or GUID).

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site.

  ## **-ListId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The id of a document library on the site. When omitted, the site root web is listed.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSitePermissions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSitePermissions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -ListId '0d5e2a7c-1b3f-4c6d-8e9f-a1b2c3d4e5f6'
```
