<#
.SYNOPSIS
    Gets aggregate recycle bin sizes for a SharePoint site.
.DESCRIPTION
    Returns item counts and bytes per recycle bin stage for a SharePoint site via the CIPP API endpoint
    /api/ListSiteRecycleBinSummary. No item names or paths are returned. The response is
    { Results, Metadata }: when more than MaxItems items exist, Results.capped is true and Metadata.nextLink
    holds the offset to pass back as -NextLink to sum the next batch. Each call sums only its own items.
.PARAMETER CustomerTenantID
    The tenant that owns the site (domain or GUID).
.PARAMETER SiteUrl
    The URL of the SharePoint site.
.PARAMETER MaxItems
    Maximum number of recycle bin items to scan in this call. Defaults to 5000 server-side.
.PARAMETER NextLink
    Offset to resume from, taken from a previous call's Metadata.nextLink.
.EXAMPLE
    Get-CIPPSiteRecycleBinSummary -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
.EXAMPLE
    Get-CIPPSiteRecycleBinSummary -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -MaxItems 1000 -NextLink '1000'
#>
function Get-CIPPSiteRecycleBinSummary {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,

        [Parameter(Mandatory = $false)]
        [int]$MaxItems,

        [Parameter(Mandatory = $false)]
        [string]$NextLink
    )

    Write-Verbose "Getting recycle bin summary for $SiteUrl in tenant $CustomerTenantID"

    $endpoint = '/api/ListSiteRecycleBinSummary'
    $params = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
        nextLink     = $NextLink
    }
    if ($PSBoundParameters.ContainsKey('MaxItems')) { $params.MaxItems = $MaxItems }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
