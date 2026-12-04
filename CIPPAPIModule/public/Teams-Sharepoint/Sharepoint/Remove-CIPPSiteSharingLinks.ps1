<#
.SYNOPSIS
Revokes the sharing links on a SharePoint site in bulk.

.DESCRIPTION
The Remove-CIPPSiteSharingLinks function revokes the sharing links and external direct grants on one site, via the CIPP API endpoint /api/ExecBulkRemoveSharingLinks. The links are taken from the cached sharing links (the sharing report sync), so links created after the last sync are not revoked.

.PARAMETER CustomerTenantID
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER SiteUrl
The full URL of the site whose links are revoked. This parameter is mandatory.

.PARAMETER Scope
Which links to revoke: Anonymous (anyone links only), External (anonymous and external) or All (every cached link, including internal). Defaults to Anonymous server-side.

.EXAMPLE
Remove-CIPPSiteSharingLinks -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing" -Scope External

Revokes the anonymous and external sharing links on the Marketing site.
#>
function Remove-CIPPSiteSharingLinks {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,
        [Parameter(Mandatory = $false)]
        [ValidateSet('Anonymous', 'External', 'All')]
        [string]$Scope
    )

    Write-Verbose "Revoking sharing links on $SiteUrl in tenant $CustomerTenantID"
    $endpoint = '/api/ExecBulkRemoveSharingLinks'
    $body = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
    }
    if ($Scope) { $body.Scope = $Scope }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
