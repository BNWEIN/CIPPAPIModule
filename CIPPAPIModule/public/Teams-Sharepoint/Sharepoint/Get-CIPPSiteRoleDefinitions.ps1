<#
.SYNOPSIS
    Lists the permission levels defined on a SharePoint site.
.DESCRIPTION
    Lists the permission levels (role definitions) of a SharePoint site, custom ones included, via the CIPP API
    endpoint /api/ListSiteRoleDefinitions. Hidden levels and Limited Access are excluded unless
    -IncludeUnassignable is given.
.PARAMETER CustomerTenantID
    The tenant that owns the site (domain or GUID).
.PARAMETER SiteUrl
    The URL of the SharePoint site.
.PARAMETER IncludeUnassignable
    Also return hidden levels and Limited Access, which must not be assigned manually.
.EXAMPLE
    Get-CIPPSiteRoleDefinitions -CustomerTenantID 'contoso.onmicrosoft.com' -SiteUrl 'https://contoso.sharepoint.com/sites/Sales' -IncludeUnassignable
#>
function Get-CIPPSiteRoleDefinitions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeUnassignable
    )

    Write-Verbose "Getting permission levels for $SiteUrl in tenant $CustomerTenantID"

    $endpoint = '/api/ListSiteRoleDefinitions'
    $params = @{
        tenantFilter        = $CustomerTenantID
        SiteUrl             = $SiteUrl
        IncludeUnassignable = $IncludeUnassignable.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
