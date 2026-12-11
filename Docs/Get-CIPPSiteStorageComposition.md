# Get-CIPPSiteStorageComposition
## SYNOPSIS
Gets the storage composition of a SharePoint site.
## DESCRIPTION
Returns the site-level storage composition (current files, previous-version estimate, recycle bin estimate
and total storage used) of a SharePoint site via the CIPP API endpoint /api/ListSiteStorageComposition.
No file names are returned.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant that owns the site (domain or GUID).

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSiteStorageComposition -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
```
