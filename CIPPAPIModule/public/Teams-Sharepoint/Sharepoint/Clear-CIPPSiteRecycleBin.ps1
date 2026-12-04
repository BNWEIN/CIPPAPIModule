<#
.SYNOPSIS
Permanently empties a SharePoint site recycle bin.

.DESCRIPTION
The Clear-CIPPSiteRecycleBin function permanently deletes the items in a site's recycle bin (first stage, second stage, or both), via the CIPP API endpoint /api/ExecEmptySiteRecycleBin. The deleted items cannot be recovered.

.PARAMETER CustomerTenantID
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER SiteUrl
The full URL of the site whose recycle bin is emptied. This parameter is mandatory.

.PARAMETER Stage
Which recycle bin stage to empty: First, Second or Both. Defaults to Both server-side. With Second, the backend falls back to SharePoint's collection-wide deleteAll() when the second-stage call fails, which may also empty the first stage.

.EXAMPLE
Clear-CIPPSiteRecycleBin -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing"

Empties both recycle bin stages of the Marketing site.

.EXAMPLE
Clear-CIPPSiteRecycleBin -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing" -Stage Second

Empties only the second-stage recycle bin of the Marketing site.
#>
function Clear-CIPPSiteRecycleBin {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$SiteUrl,
        [Parameter(Mandatory = $false)]
        [ValidateSet('First', 'Second', 'Both')]
        [string]$Stage
    )

    Write-Verbose "Emptying recycle bin of $SiteUrl in tenant $CustomerTenantID"
    $endpoint = '/api/ExecEmptySiteRecycleBin'
    $body = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
    }
    if ($Stage) { $body.Stage = $Stage }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
