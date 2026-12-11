<#
.SYNOPSIS
    Lists the permissions of a SharePoint site or document library.
.DESCRIPTION
    Lists the inheritance state and every role assignment of a SharePoint scope via the CIPP API endpoint
    /api/ListSitePermissions, one row per principal and permission level. Limited Access assignments are
    returned but flagged as system managed.
.PARAMETER CustomerTenantID
    The tenant that owns the site (domain or GUID).
.PARAMETER SiteUrl
    The URL of the SharePoint site.
.PARAMETER ListId
    The id of a document library on the site. When omitted, the site root web is listed.
.EXAMPLE
    Get-CIPPSitePermissions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales'
.EXAMPLE
    Get-CIPPSitePermissions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -ListId '0d5e2a7c-1b3f-4c6d-8e9f-a1b2c3d4e5f6'
#>
function Get-CIPPSitePermissions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,

        [Parameter(Mandatory = $false)]
        [string]$ListId
    )

    Write-Verbose "Getting permissions for $SiteUrl in tenant $CustomerTenantID"

    $endpoint = '/api/ListSitePermissions'
    $params = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
        ListId       = $ListId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
