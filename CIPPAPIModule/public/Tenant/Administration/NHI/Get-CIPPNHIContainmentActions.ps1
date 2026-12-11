<#
.SYNOPSIS
    Gets the catalog of Non-Human Identity (NHI) containment actions.
.DESCRIPTION
    Calls the /api/ListNHIContainmentActions endpoint. Returns each containment action's id, label,
    description, impact, whether it is reversible, whether it runs by default, its run order, the case
    section and parameter its targets come from, and what releasing the case does with it.
.EXAMPLE
    Get-CIPPNHIContainmentActions
#>
function Get-CIPPNHIContainmentActions {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting NHI containment actions catalog'

    $endpoint = '/api/ListNHIContainmentActions'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
