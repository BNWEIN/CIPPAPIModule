<#
.SYNOPSIS
    Lists where each Entra group is used.
.DESCRIPTION
    Compiles where each Entra group is used (Conditional Access, Intune assignments, group-based licensing, Teams,
    nested groups, Entra roles, enterprise applications, Exchange transport rules), via the CIPP API endpoint
    /api/ListGroupUsage. Always served from the CIPP reporting database cache.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants'.
.EXAMPLE
    Get-CIPPGroupUsage -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPGroupUsage {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting group usage report for tenant $CustomerTenantID"

    $endpoint = '/api/ListGroupUsage'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
