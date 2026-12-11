# Get-CIPPSiteRecycleBin
## SYNOPSIS
ListSiteRecycleBin.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListSiteRecycleBin.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query.

  ## **-SiteURL**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site to query. Required by the backend.

  ## **-MaxItems**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Number of items to return in this call. Defaults to 5000 server-side. When the bin holds more, the response's Metadata.nextLink is set.

  ## **-NextLink**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Offset to resume from, taken from a previous call's Metadata.nextLink.

 #### EXAMPLE 1
```powershell
Get-CIPPSiteRecycleBin -CustomerTenantID '<CustomerTenantID>' -SiteURL '<SiteURL>'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSiteRecycleBin -CustomerTenantID 'contoso.onmicrosoft.com' -SiteURL 'https://contoso.sharepoint.com/sites/HR' -MaxItems 1000 -NextLink '1000'
```

