# Get-CIPPSiteActivity
## SYNOPSIS
Lists cached activity of SharePoint and Teams sites.
## DESCRIPTION
Returns the site activity rows (usage and last activity per SharePoint or Teams site, OneDrive excluded)
from the CIPP reporting database via the CIPP API endpoint /api/ListSiteActivity. The data comes from the
SiteActivity cache only, so it is as fresh as the last cache run; each row carries a CacheTimestamp.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list site activity for (domain or GUID), or 'AllTenants'.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional site-type filter: 'SharePoint' or 'TeamsSite'. Omit to return both.

  ## **-SiteId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional SharePoint site id to return only that site.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSiteActivity -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSiteActivity -CustomerTenantID 'contoso.onmicrosoft.com' -Type 'TeamsSite'
```
