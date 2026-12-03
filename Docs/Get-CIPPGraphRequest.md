# Get-CIPPGraphRequest
## SYNOPSIS
Retrieves graph data from a specified endpoint for a given tenant.
## DESCRIPTION
The Get-CIPPGraphRequest function queries a specified Graph endpoint for a specific tenant and retrieves the graph data. It supports various optional parameters for customization.
# PARAMETERS

## **-CustomerTenantId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant for which the graph data is requested. This parameter is mandatory.

  ## **-GraphEndPoint**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the endpoint URL of the Graph API. This parameter is mandatory.

  ## **-count**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Specifies whether to include the count of items in the response. This parameter is optional.

  ## **-Select**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the properties to include in the response. This parameter is optional.

  ## **-DisablePagination**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Specifies whether to disable pagination in the response. Sent only when given: left out, the backend follows every page, except for -Top 1, which returns a single page. This parameter is optional.

  ## **-Top**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the maximum number of items to include in the response. This parameter is optional.

  ## **-Format**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the format of the response. This parameter is optional.

  ## **-Filter**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the filter to apply to the response. This parameter is optional.

  ## **-Expand**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the properties to expand in the response. This parameter is optional.

  ## **-Search**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the search query to apply to the response. This parameter is optional.

  ## **-ReverseTenantLookupProperty**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the property to use for reverse tenant lookup (defaults to tenantId server-side). Only used together with -ReverseTenantLookup. This parameter is optional.

  ## **-ReverseTenantLookup**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Adds a TenantInfo property to each result, resolved from the tenant ID in -ReverseTenantLookupProperty. This parameter is optional.

  ## **-AsApp**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Calls Graph with the application's own permissions instead of delegated access. Retry with this when a request returns a permission error (admin endpoints such as admin/sharepoint/settings). This parameter is optional.

  ## **-Version**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Graph API version to call: v1.0 or beta. Defaults to beta server-side. This parameter is optional.

  ## **-OrderBy**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the $orderby clause to sort the results by in Graph. This parameter is optional.

  ## **-CountOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns just the number of matching records instead of the records themselves. This parameter is optional.

  ## **-Sort**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Property name the backend sorts the results by after retrieving them. This parameter is optional.

  ## **-IgnoreErrors**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns a Graph error as a normal response (HTTP 200) instead of failing the request. This parameter is optional.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "users" -Select "displayName,mail" -DisablePagination $true -Top 10

Retrieves graph data from the specified endpoint for the tenant with ID "contoso.onmicrosoft.com". The response includes only the "displayName" and "mail" properties, disables pagination, and includes a maximum of 10 items in the response.
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "contracts" -ReverseTenantLookup -ReverseTenantLookupProperty "customerId" -Version "v1.0" -OrderBy "displayName"

Retrieves the tenant's contracts from Graph v1.0 sorted by displayName, with a TenantInfo property resolved from each contract's customerId.
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "admin/sharepoint/settings" -AsApp -IgnoreErrors

Reads an admin endpoint with the application's permissions and returns a Graph error as data instead of failing.
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "users" -CountOnly

Returns the number of users in the tenant.
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "groups" -Select "displayName,mail" -Sort "displayName"

Retrieves the tenant's groups, sorted by displayName by the backend.
```

