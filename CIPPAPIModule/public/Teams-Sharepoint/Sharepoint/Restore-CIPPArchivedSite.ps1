<#
.SYNOPSIS
Reactivates an archived SharePoint or OneDrive site.

.DESCRIPTION
The Restore-CIPPArchivedSite function reactivates (unarchives) a Microsoft 365 Archive site, via the CIPP API endpoint /api/ExecReactivateSite. Reactivation is asynchronous (it can take up to 24 hours) and, for fully archived accounts, may incur Microsoft 365 Archive charges and requires Unlicensed OneDrive billing to be enabled on the tenant.

.PARAMETER CustomerTenantID
The tenant the archived site belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER SiteUrl
The full web URL of the archived site or OneDrive. This parameter is mandatory.

.PARAMETER SiteId
The site-collection GUID (sharepointIds.siteId). Pass it together with WebId so the site id is built without a lookup against the locked site; without them, the site is resolved by URL. When both are given they decide which site is reactivated (SiteUrl only supplies the hostname), so they must belong to the site at SiteUrl.

.PARAMETER WebId
The web GUID (sharepointIds.webId). Must be passed together with SiteId.

.EXAMPLE
Restore-CIPPArchivedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso-my.sharepoint.com/personal/user_contoso_com"

Starts reactivation of the archived OneDrive of user@contoso.com.

.EXAMPLE
Restore-CIPPArchivedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Archive" -SiteId "12345678-1234-1234-1234-123456789abc" -WebId "87654321-4321-4321-4321-cba987654321"

Starts reactivation of the archived site using its known ids.
#>
function Restore-CIPPArchivedSite {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,
        [Parameter(Mandatory = $false)]
        [guid]$SiteId,
        [Parameter(Mandatory = $false)]
        [guid]$WebId
    )

    Write-Verbose "Reactivating archived site $SiteUrl in tenant $CustomerTenantID"
    $endpoint = '/api/ExecReactivateSite'
    $body = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
    }
    if ($PSBoundParameters.ContainsKey('SiteId') -ne $PSBoundParameters.ContainsKey('WebId')) {
        throw 'SiteId and WebId must be passed together.'
    }
    if ($SiteId) { $body.SiteId = $SiteId.ToString() }
    if ($WebId) { $body.WebId = $WebId.ToString() }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
