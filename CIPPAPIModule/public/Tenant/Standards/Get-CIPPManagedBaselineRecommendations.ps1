<#
.SYNOPSIS
    Lists the Managed Baselines recommendations for a tenant.
.DESCRIPTION
    Retrieves the Managed Baselines recommendations that apply to one tenant from its last scan (the entries of
    CyberDrain's list the tenant differs on), with the state of that scan in Metadata, via the CIPP API endpoint
    /api/ListManagedBaselineRecommendations. Needs the Managed Baselines integration enabled and a single tenant.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER Draft
    Return the baseline that Generate Baseline prepared instead, in the shape the baseline editor loads: one
    stage with the chosen standards, all with remediation off.
.EXAMPLE
    Get-CIPPManagedBaselineRecommendations -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPManagedBaselineRecommendations -CustomerTenantID 'contoso.onmicrosoft.com' -Draft
#>
function Get-CIPPManagedBaselineRecommendations {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$Draft
    )

    Write-Verbose "Getting managed baseline recommendations for tenant $CustomerTenantID"

    $endpoint = '/api/ListManagedBaselineRecommendations'
    $params = @{
        tenantFilter = $CustomerTenantID
        draft        = $Draft.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
