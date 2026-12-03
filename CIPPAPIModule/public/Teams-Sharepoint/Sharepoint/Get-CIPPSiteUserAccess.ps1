<#
.SYNOPSIS
    Explains how a user can reach a SharePoint site or document library.
.DESCRIPTION
    Returns every route that grants one user access to a SharePoint site or library, and the permission level
    each route carries, via the CIPP API endpoint /api/ListSiteUserAccess. Routes checked: site collection
    administrator, direct grants, SharePoint group membership, Entra/Microsoft 365 group membership (nested),
    tenant-wide claims and cached sharing links.
.PARAMETER CustomerTenantID
    The tenant that owns the site (domain or GUID).
.PARAMETER SiteUrl
    The URL of the SharePoint site.
.PARAMETER UserPrincipalName
    The user to explain access for.
.PARAMETER ListId
    The id of a document library on the site. When omitted, the site itself is evaluated.
.EXAMPLE
    Get-CIPPSiteUserAccess -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -UserPrincipalName 'user@contoso.com'
#>
function Get-CIPPSiteUserAccess {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $false)]
        [string]$ListId
    )

    Write-Verbose "Getting access routes for $UserPrincipalName on $SiteUrl in tenant $CustomerTenantID"

    $endpoint = '/api/ListSiteUserAccess'
    $params = @{
        tenantFilter      = $CustomerTenantID
        SiteUrl           = $SiteUrl
        UserPrincipalName = $UserPrincipalName
        ListId            = $ListId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
