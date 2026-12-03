<#
.SYNOPSIS
    Lists the managed baselines CyberDrain publishes.
.DESCRIPTION
    Retrieves the baselines CyberDrain publishes through the Managed Baselines integration via the CIPP API
    endpoint /api/ListManagedBaselineTemplates, marking the ones already added to this instance and the ones
    CyberDrain has updated since. Not tenant-scoped.
.EXAMPLE
    Get-CIPPManagedBaselineTemplates
#>
function Get-CIPPManagedBaselineTemplates {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting managed baseline templates'

    $endpoint = '/api/ListManagedBaselineTemplates'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
