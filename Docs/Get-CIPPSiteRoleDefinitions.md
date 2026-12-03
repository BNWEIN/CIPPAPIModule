# Get-CIPPSiteRoleDefinitions
## SYNOPSIS
Lists the permission levels defined on a SharePoint site.
## DESCRIPTION
Lists the permission levels (role definitions) of a SharePoint site, custom ones included, via the CIPP API
endpoint /api/ListSiteRoleDefinitions. Hidden levels and Limited Access are excluded unless
-IncludeUnassignable is given.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant that owns the site (domain or GUID).

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site.

  ## **-IncludeUnassignable**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Also return hidden levels and Limited Access, which must not be assigned manually.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSiteRoleDefinitions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -IncludeUnassignable
```
