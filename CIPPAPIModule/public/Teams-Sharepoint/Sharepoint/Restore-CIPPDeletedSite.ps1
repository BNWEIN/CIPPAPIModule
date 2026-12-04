<#
.SYNOPSIS
Restores a deleted SharePoint site from the tenant recycle bin.

.DESCRIPTION
The Restore-CIPPDeletedSite function restores a deleted SharePoint site from the tenant recycle bin of the specified customer tenant, via the CIPP API endpoint /api/ExecRestoreDeletedSite. Large sites can keep restoring after the call returns.

.PARAMETER CustomerTenantID
The tenant the site belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER SiteUrl
The full URL of the deleted site, as listed by Get-CIPPDeletedSites. This parameter is mandatory.

.EXAMPLE
Restore-CIPPDeletedSite -CustomerTenantID "contoso.onmicrosoft.com" -SiteUrl "https://contoso.sharepoint.com/sites/Marketing"

Restores the deleted Marketing site.
#>
function Restore-CIPPDeletedSite {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$SiteUrl
    )

    Write-Verbose "Restoring deleted site $SiteUrl in tenant $CustomerTenantID"
    $endpoint = '/api/ExecRestoreDeletedSite'
    $body = @{
        tenantFilter = $CustomerTenantID
        SiteUrl      = $SiteUrl
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
