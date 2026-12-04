<#
.SYNOPSIS
    Removes Defender custom indicators from a tenant.
.DESCRIPTION
    Removes up to 500 Microsoft Defender for Endpoint custom indicators from one tenant by their Defender ids,
    via the CIPP API endpoint RemoveDefenderIndicator. Ids that no longer exist are treated as removed, so a retry is safe.
.PARAMETER CustomerTenantID
    One tenant: its default domain or tenant id.
.PARAMETER IndicatorIDs
    The Defender ids of the indicators to remove, as listed by Get-CIPPDefenderIndicators. The endpoint accepts up to 500 distinct ids.
.EXAMPLE
    Remove-CIPPDefenderIndicator -CustomerTenantID 'contoso.onmicrosoft.com' -IndicatorIDs '1', '2'
#>
function Remove-CIPPDefenderIndicator {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$IndicatorIDs
    )

    Write-Verbose "Removing $($IndicatorIDs.Count) Defender indicator(s) in tenant $CustomerTenantID"

    $endpoint = '/api/RemoveDefenderIndicator'
    $body = @{
        tenantFilter = $CustomerTenantID
        IndicatorIds = @($IndicatorIDs)
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
