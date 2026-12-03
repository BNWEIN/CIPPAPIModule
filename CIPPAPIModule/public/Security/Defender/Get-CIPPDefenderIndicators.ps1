<#
.SYNOPSIS
    Lists the Microsoft Defender for Endpoint custom indicators of a tenant.
.DESCRIPTION
    Retrieves the Defender for Endpoint custom indicators (file hashes, certificates, IP addresses, URLs and
    domains) with their action via the CIPP API endpoint /api/ListDefenderIndicators. A single tenant is read live
    from Defender unless -UseReportDB is set; AllTenants always reads the reporting database cache.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.PARAMETER UseReportDB
    Serve a single tenant from the reporting database cache instead of live Defender.
.EXAMPLE
    Get-CIPPDefenderIndicators -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPDefenderIndicators -CustomerTenantID 'contoso.onmicrosoft.com' -UseReportDB
#>
function Get-CIPPDefenderIndicators {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting Defender indicators for tenant $CustomerTenantID"

    $endpoint = '/api/ListDefenderIndicators'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
