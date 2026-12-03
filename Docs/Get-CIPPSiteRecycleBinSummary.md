# Get-CIPPSiteRecycleBinSummary
## SYNOPSIS
Gets aggregate recycle bin sizes for a SharePoint site.
## DESCRIPTION
Returns item counts and bytes per recycle bin stage for a SharePoint site via the CIPP API endpoint
/api/ListSiteRecycleBinSummary. No item names or paths are returned. The response is
{ Results, Metadata }: when more than MaxItems items exist, Results.capped is true and Metadata.nextLink
holds the offset to pass back as -NextLink to sum the next batch. Each call sums only its own items.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant that owns the site (domain or GUID).

  ## **-SiteUrl**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The URL of the SharePoint site.

  ## **-MaxItems**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Maximum number of recycle bin items to scan in this call. Defaults to 5000 server-side.

  ## **-NextLink**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Offset to resume from, taken from a previous call's Metadata.nextLink.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSiteRecycleBinSummary -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSiteRecycleBinSummary -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -MaxItems 1000 -NextLink '1000'
```
