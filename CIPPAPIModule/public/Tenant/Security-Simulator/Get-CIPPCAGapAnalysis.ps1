<#
.SYNOPSIS
    Gets the Conditional Access gap analysis for a tenant.
.DESCRIPTION
    Calls the /api/ListCAGapAnalysis endpoint. Builds the Conditional Access gap analysis for one tenant
    from the cached policies: findings, the persona-by-control coverage matrix and the 1 to 10 posture
    score. licensed is false when the tenant lacks the Entra licence, analysisError holds a failure.
.PARAMETER CustomerTenantID
    The tenant to analyse (domain or GUID). AllTenants is not supported.
.EXAMPLE
    Get-CIPPCAGapAnalysis -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPCAGapAnalysis {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Conditional Access gap analysis for tenant $CustomerTenantID"

    $endpoint = '/api/ListCAGapAnalysis'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
