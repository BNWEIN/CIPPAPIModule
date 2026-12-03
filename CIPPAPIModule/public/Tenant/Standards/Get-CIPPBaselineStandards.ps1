<#
.SYNOPSIS
    Lists the baseline standard catalog.
.DESCRIPTION
    Retrieves the baseline definition catalog via the CIPP API endpoint /api/ListBaselineStandards: the standards
    available to add to a baseline, including their configurable variables and metadata. Not tenant-scoped.
.EXAMPLE
    Get-CIPPBaselineStandards
#>
function Get-CIPPBaselineStandards {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting baseline standards catalog'

    $endpoint = '/api/ListBaselineStandards'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
