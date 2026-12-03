<#
.SYNOPSIS
    Lists cached activity of SharePoint and Teams sites.
.DESCRIPTION
    Returns the site activity rows (usage and last activity per SharePoint or Teams site, OneDrive excluded)
    from the CIPP reporting database via the CIPP API endpoint /api/ListSiteActivity. The data comes from the
    SiteActivity cache only, so it is as fresh as the last cache run; each row carries a CacheTimestamp.
.PARAMETER CustomerTenantID
    The tenant to list site activity for (domain or GUID), or 'AllTenants'.
.PARAMETER Type
    Optional site-type filter: 'SharePoint' or 'TeamsSite'. Omit to return both.
.PARAMETER SiteId
    Optional SharePoint site id to return only that site.
.EXAMPLE
    Get-CIPPSiteActivity -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPSiteActivity -CustomerTenantID 'contoso.onmicrosoft.com' -Type 'TeamsSite'
#>
function Get-CIPPSiteActivity {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('SharePoint', 'TeamsSite')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [string]$SiteId
    )

    Write-Verbose "Getting cached site activity for tenant $CustomerTenantID"

    $endpoint = '/api/ListSiteActivity'
    $params = @{
        tenantFilter = $CustomerTenantID
        Type         = $Type
        siteId       = $SiteId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
