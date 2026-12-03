<#
.SYNOPSIS
    ListSPOVersionCleanup.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListSPOVersionCleanup.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER SiteURL
    The URL of the SharePoint site to query. Required by the backend.

.EXAMPLE
    Get-CIPPSPOVersionCleanup -CustomerTenantID '<CustomerTenantID>' -SiteURL '<SiteURL>'
#>
function Get-CIPPSPOVersionCleanup {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$SiteURL

    )

    Write-Verbose 'Retrieving ListSPOVersionCleanup from the CIPP API'

    $endpoint = '/api/ListSPOVersionCleanup'
    $params = @{
        tenantFilter               = $CustomerTenantID
        SiteUrl                    = $SiteURL
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
