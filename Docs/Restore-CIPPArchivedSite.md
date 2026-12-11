# Restore-CIPPArchivedSite
## SYNOPSIS
Reactivates an archived SharePoint or OneDrive site.
## DESCRIPTION
The Restore-CIPPArchivedSite function reactivates (unarchives) a Microsoft 365 Archive site, via the CIPP API endpoint /api/ExecReactivateSite. Reactivation is asynchronous (it can take up to 24 hours) and, for fully archived accounts, may incur Microsoft 365 Archive charges and requires Unlicensed OneDrive billing to be enabled on the tenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the archived site belongs to (domain or GUID). This parameter is mandatory.

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The full web URL of the archived site or OneDrive. This parameter is mandatory.

  ## **-SiteId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The site-collection GUID (sharepointIds.siteId). Pass it together with WebId so the site id is built without a lookup against the locked site; without them, the site is resolved by URL. When both are given they decide which site is reactivated (SiteUrl only supplies the hostname), so they must belong to the site at SiteUrl.

  ## **-WebId**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The web GUID (sharepointIds.webId). Must be passed together with SiteId.

 #### EXAMPLE 1
```powershell
PS > Restore-CIPPArchivedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso-my.sharepoint.com/personal/user_contoso_com"

Starts reactivation of the archived OneDrive of user@contoso.com.
```
 #### EXAMPLE 2
```powershell
PS > Restore-CIPPArchivedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Archive" -SiteId "12345678-1234-1234-1234-123456789abc" -WebId "87654321-4321-4321-4321-cba987654321"

Starts reactivation of the archived site using its known ids.
```
