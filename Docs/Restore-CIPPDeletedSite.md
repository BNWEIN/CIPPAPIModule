# Restore-CIPPDeletedSite
## SYNOPSIS
Restores a deleted SharePoint site from the tenant recycle bin.
## DESCRIPTION
The Restore-CIPPDeletedSite function restores a deleted SharePoint site from the tenant recycle bin of the specified customer tenant, via the CIPP API endpoint /api/ExecRestoreDeletedSite. Large sites can keep restoring after the call returns.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The full URL of the deleted site, as listed by Get-CIPPDeletedSites. This parameter is mandatory.

 #### EXAMPLE 1
```powershell
PS > Restore-CIPPDeletedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing"

Restores the deleted Marketing site.
```
