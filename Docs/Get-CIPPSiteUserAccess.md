# Get-CIPPSiteUserAccess
## SYNOPSIS
Explains how a user can reach a SharePoint site or document library.
## DESCRIPTION
Returns every route that grants one user access to a SharePoint site or library, and the permission level
each route carries, via the CIPP API endpoint /api/ListSiteUserAccess. Routes checked: site collection
administrator, direct grants, SharePoint group membership, Entra/Microsoft 365 group membership (nested),
tenant-wide claims and cached sharing links.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant that owns the site (domain or GUID).

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site.

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user to explain access for.

  ## **-ListId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The id of a document library on the site. When omitted, the site itself is evaluated.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSiteUserAccess -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -UserPrincipalName 'user@contoso.com'
```
