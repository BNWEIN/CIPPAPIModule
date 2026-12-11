<#
.SYNOPSIS
    Lists the baselines configured in CIPP.
.DESCRIPTION
    Retrieves every baseline with its stages, per-stage rollout occupancy and per-tenant stage states via the
    CIPP API endpoint /api/ListBaselines. Not tenant-scoped.
.EXAMPLE
    Get-CIPPBaselines
#>
function Get-CIPPBaselines {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting baselines'

    $endpoint = '/api/ListBaselines'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
