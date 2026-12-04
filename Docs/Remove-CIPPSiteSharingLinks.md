# Remove-CIPPSiteSharingLinks
## SYNOPSIS
Revokes the sharing links on a SharePoint site in bulk.
## DESCRIPTION
The Remove-CIPPSiteSharingLinks function revokes the sharing links and external direct grants on one site, via the CIPP API endpoint /api/ExecBulkRemoveSharingLinks. The links are taken from the cached sharing links (the sharing report sync), so links created after the last sync are not revoked.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The full URL of the site whose links are revoked. This parameter is mandatory.

  ## **-Scope**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Which links to revoke: Anonymous (anyone links only), External (anonymous and external) or All (every cached link, including internal). Defaults to Anonymous server-side.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPSiteSharingLinks -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing" -Scope External

Revokes the anonymous and external sharing links on the Marketing site.
```
