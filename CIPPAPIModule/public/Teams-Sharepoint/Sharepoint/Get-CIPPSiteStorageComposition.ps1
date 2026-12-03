<#
.SYNOPSIS
    Gets the storage composition of a SharePoint site.
.DESCRIPTION
    Returns the site-level storage composition (current files, previous-version estimate, recycle bin estimate
    and total storage used) of a SharePoint site via the CIPP API endpoint /api/ListSiteStorageComposition.
    No file names are returned.
.PARAMETER CustomerTenantID
    The tenant that owns the site (domain or GUID).
.PARAMETER SiteUrl
    The URL of the SharePoint site.
.EXAMPLE
    Get-CIPPSiteStorageComposition -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
#>
function Get-CIPPSiteStorageComposition {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteUrl
    )

    Write-Verbose "Getting storage composition for $SiteUrl in tenant $CustomerTenantID"

    $endpoint = '/api/ListSiteStorageComposition'
    $params = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
