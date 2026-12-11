<#
.SYNOPSIS
    Retrieves graph data from a specified endpoint for a given tenant.

.DESCRIPTION
    The Get-CIPPGraphRequest function queries a specified Graph endpoint for a specific tenant and retrieves the graph data. It supports various optional parameters for customization.

.PARAMETER CustomerTenantId
    Specifies the ID of the customer tenant for which the graph data is requested. This parameter is mandatory.

.PARAMETER GraphEndPoint
    Specifies the endpoint URL of the Graph API. This parameter is mandatory.

.PARAMETER count
    Specifies whether to include the count of items in the response. This parameter is optional.

.PARAMETER Select
    Specifies the properties to include in the response. This parameter is optional.

.PARAMETER DisablePagination
    Specifies whether to disable pagination in the response. Sent only when given: left out, the backend follows every page, except for -Top 1, which returns a single page. This parameter is optional.

.PARAMETER Top
    Specifies the maximum number of items to include in the response. This parameter is optional.

.PARAMETER Format
    Specifies the format of the response. This parameter is optional.

.PARAMETER Filter
    Specifies the filter to apply to the response. This parameter is optional.

.PARAMETER Expand
    Specifies the properties to expand in the response. This parameter is optional.

.PARAMETER Search
    Specifies the search query to apply to the response. This parameter is optional.

.PARAMETER ReverseTenantLookupProperty
    Specifies the property to use for reverse tenant lookup (defaults to tenantId server-side). Only used together with -ReverseTenantLookup. This parameter is optional.

.PARAMETER ReverseTenantLookup
    Adds a TenantInfo property to each result, resolved from the tenant ID in -ReverseTenantLookupProperty. This parameter is optional.

.PARAMETER AsApp
    Calls Graph with the application's own permissions instead of delegated access. Retry with this when a request returns a permission error (admin endpoints such as admin/sharepoint/settings). This parameter is optional.

.PARAMETER Version
    Graph API version to call: v1.0 or beta. Defaults to beta server-side. This parameter is optional.

.PARAMETER OrderBy
    Specifies the $orderby clause to sort the results by in Graph. This parameter is optional.

.PARAMETER CountOnly
    Returns just the number of matching records instead of the records themselves. This parameter is optional.

.PARAMETER Sort
    Property name the backend sorts the results by after retrieving them. This parameter is optional.

.PARAMETER IgnoreErrors
    Returns a Graph error as a normal response (HTTP 200) instead of failing the request. This parameter is optional.

.EXAMPLE
    Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "users" -Select "displayName,mail" -DisablePagination $true -Top 10

    Retrieves graph data from the specified endpoint for the tenant with ID "contoso.onmicrosoft.com". The response includes only the "displayName" and "mail" properties, disables pagination, and includes a maximum of 10 items in the response.

.EXAMPLE
    Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "contracts" -ReverseTenantLookup -ReverseTenantLookupProperty "customerId" -Version "v1.0" -OrderBy "displayName"

    Retrieves the tenant's contracts from Graph v1.0 sorted by displayName, with a TenantInfo property resolved from each contract's customerId.

.EXAMPLE
    Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "admin/sharepoint/settings" -AsApp -IgnoreErrors

    Reads an admin endpoint with the application's permissions and returns a Graph error as data instead of failing.

.EXAMPLE
    Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "users" -CountOnly

    Returns the number of users in the tenant.

.EXAMPLE
    Get-CIPPGraphRequest -CustomerTenantId "contoso.onmicrosoft.com" -GraphEndPoint "groups" -Select "displayName,mail" -Sort "displayName"

    Retrieves the tenant's groups, sorted by displayName by the backend.

#>
function Get-CIPPGraphRequest {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantId,
        [Parameter(Mandatory = $true)]
        [string]$GraphEndPoint,
        [Parameter(Mandatory = $false)]
        [bool]$count,
        [Parameter(Mandatory = $false)]
        [string]$Select,
        [Parameter(Mandatory = $false)]
        [bool]$DisablePagination,
        [Parameter(Mandatory = $false)]
        [string]$Top,
        [Parameter(Mandatory = $false)]
        [string]$Format,
        [Parameter(Mandatory = $false)]
        [string]$Filter,
        [Parameter(Mandatory = $false)]
        [string]$Expand,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [string]$ReverseTenantLookupProperty,
        [Parameter(Mandatory = $false)]
        [switch]$ReverseTenantLookup,
        [Parameter(Mandatory = $false)]
        [switch]$AsApp,
        [Parameter(Mandatory = $false)]
        [ValidateSet('v1.0', 'beta')]
        [string]$Version,
        [Parameter(Mandatory = $false)]
        [string]$OrderBy,
        [Parameter(Mandatory = $false)]
        [switch]$CountOnly,
        [Parameter(Mandatory = $false)]
        [string]$Sort,
        [Parameter(Mandatory = $false)]
        [switch]$IgnoreErrors
    )

    Write-Verbose "Querying Graph Endpoint $GraphEndPoint for tenant $CustomerTenantId"
    $endpoint = '/api/ListGraphRequest'
    $params = [ordered]@{
        tenantFilter = $CustomerTenantID
        endpoint     = $GraphEndPoint
    }

    $optionalParams = @{
        '$count'                      = if ($count -eq $true) { 'true' } else { $null }
        '$select'                     = $Select
        'NoPagination'                = if (!$PSBoundParameters.ContainsKey('DisablePagination')) { $null } elseif ($DisablePagination) { 'true' } else { 'false' }
        '$top'                        = $Top
        '$format'                     = $Format
        '$filter'                     = $Filter
        '$expand'                     = $Expand
        '$search'                     = $Search
        'reverseTenantLookupProperty' = $ReverseTenantLookupProperty
        'ReverseTenantLookup'         = if ($ReverseTenantLookup.IsPresent) { 'true' } else { $null }
        'AsApp'                       = if ($AsApp.IsPresent) { 'true' } else { $null }
        'Version'                     = $Version
        '$orderby'                    = $OrderBy
        'CountOnly'                   = if ($CountOnly.IsPresent) { 'true' } else { $null }
        'Sort'                        = $Sort
        'IgnoreErrors'                = if ($IgnoreErrors.IsPresent) { 'true' } else { $null }
    }

    foreach ($key in $optionalParams.Keys) {
        if ($optionalParams[$key]) {
            $params[$key] = $optionalParams[$key]
        }
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}