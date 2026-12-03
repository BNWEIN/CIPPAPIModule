<#
.SYNOPSIS
    ListSiteRecycleBin.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListSiteRecycleBin.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER SiteURL
    The URL of the SharePoint site to query. Required by the backend.

.PARAMETER MaxItems
    Number of items to return in this call. Defaults to 5000 server-side. When the bin holds more, the response's Metadata.nextLink is set.

.PARAMETER NextLink
    Offset to resume from, taken from a previous call's Metadata.nextLink.

.EXAMPLE
    Get-CIPPSiteRecycleBin -CustomerTenantID '<CustomerTenantID>' -SiteURL '<SiteURL>'

.EXAMPLE
    Get-CIPPSiteRecycleBin -CustomerTenantID 'contoso.onmicrosoft.com' -SiteURL 'https://contoso.sharepoint.com/sites/HR' -MaxItems 1000 -NextLink '1000'
    Gets the second page of 1000 recycle bin items, resuming from the Metadata.nextLink of the first call.
#>
function Get-CIPPSiteRecycleBin {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteURL,

        [Parameter(Mandatory = $false)]
        [int]$MaxItems,

        [Parameter(Mandatory = $false)]
        [string]$NextLink

    )

    Write-Verbose 'Retrieving ListSiteRecycleBin from the CIPP API'

    $endpoint = '/api/ListSiteRecycleBin'
    $params = @{
        tenantFilter               = $CustomerTenantID
        SiteUrl                    = $SiteURL
    }
    if ($PSBoundParameters.ContainsKey('MaxItems')) { $params['MaxItems'] = $MaxItems }
    if ($PSBoundParameters.ContainsKey('NextLink')) { $params['nextLink'] = $NextLink }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
