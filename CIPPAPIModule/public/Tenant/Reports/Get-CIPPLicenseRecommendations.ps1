<#
.SYNOPSIS
    Gets the license recommendation report for a tenant.
.DESCRIPTION
    Retrieves the license recommendation report via the CIPP API endpoint /api/ListLicenseRecommendations: the
    waste tiers from the license optimization report plus evidence-based downgrade targets (from 90-day usage
    reports against the license catalog), consolidation and protection upgrades, and the recommended
    annual/monthly commitment split per SKU. Needs a single tenant, AllTenants is refused.
.PARAMETER CustomerTenantID
    The tenant to report on (domain or GUID).
.PARAMETER Currency
    Currency the money figures are resolved in (ISO code); defaults to USD server-side.
.PARAMETER InactiveDays
    Sign-in / activity age in days past which a user counts as inactive; defaults to 90 server-side.
.PARAMETER TenureMonths
    Months a seat must have been assigned to count as stable for an annual commitment; defaults to 6 server-side.
.PARAMETER RecommendDowngrades
    Include downgrade recommendations; on by default server-side.
.PARAMETER RecommendUpgrades
    Include consolidation and protection upgrade recommendations; on by default server-side.
.PARAMETER RecommendTerms
    Include the annual/monthly commitment recommendation; on by default server-side.
.PARAMETER ProtectSecurityFeatures
    Keep users on SKUs whose security features they rely on when recommending downgrades; on by default server-side.
.EXAMPLE
    Get-CIPPLicenseRecommendations -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPLicenseRecommendations -CustomerTenantID 'contoso.onmicrosoft.com' -Currency 'EUR' -InactiveDays 60 -RecommendUpgrades $false
#>
function Get-CIPPLicenseRecommendations {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$Currency,

        [Parameter(Mandatory = $false)]
        [int]$InactiveDays,

        [Parameter(Mandatory = $false)]
        [int]$TenureMonths,

        [Parameter(Mandatory = $false)]
        [bool]$RecommendDowngrades,

        [Parameter(Mandatory = $false)]
        [bool]$RecommendUpgrades,

        [Parameter(Mandatory = $false)]
        [bool]$RecommendTerms,

        [Parameter(Mandatory = $false)]
        [bool]$ProtectSecurityFeatures
    )

    Write-Verbose "Getting license recommendations for tenant $CustomerTenantID"

    $endpoint = '/api/ListLicenseRecommendations'
    $params = @{
        tenantFilter = $CustomerTenantID
        currency     = $Currency
    }
    # Unset numbers and toggles stay off the query so the server defaults apply
    $optionalParams = @{
        inactiveDays            = 'InactiveDays'
        tenureMonths            = 'TenureMonths'
        recommendDowngrades     = 'RecommendDowngrades'
        recommendUpgrades       = 'RecommendUpgrades'
        recommendTerms          = 'RecommendTerms'
        protectSecurityFeatures = 'ProtectSecurityFeatures'
    }
    foreach ($key in $optionalParams.Keys) {
        if ($PSBoundParameters.ContainsKey($optionalParams[$key])) { $params[$key] = $PSBoundParameters[$optionalParams[$key]] }
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
