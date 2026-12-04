# Clear-CIPPSiteRecycleBin
## SYNOPSIS
Permanently empties a SharePoint site recycle bin.
## DESCRIPTION
The Clear-CIPPSiteRecycleBin function permanently deletes the items in a site's recycle bin (first stage, second stage, or both), via the CIPP API endpoint /api/ExecEmptySiteRecycleBin. The deleted items cannot be recovered.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The full URL of the site whose recycle bin is emptied. This parameter is mandatory.

  ## **-Stage**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Which recycle bin stage to empty: First, Second or Both. Defaults to Both server-side. With Second, the backend falls back to SharePoint's collection-wide deleteAll() when the second-stage call fails, which may also empty the first stage.

 #### EXAMPLE 1
```powershell
PS > Clear-CIPPSiteRecycleBin -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing"

Empties both recycle bin stages of the Marketing site.
```
 #### EXAMPLE 2
```powershell
PS > Clear-CIPPSiteRecycleBin -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing" -Stage Second

Empties only the second-stage recycle bin of the Marketing site.
```
