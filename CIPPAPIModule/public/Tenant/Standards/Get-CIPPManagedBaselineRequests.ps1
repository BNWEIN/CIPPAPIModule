<#
.SYNOPSIS
    Lists the custom baselines requested from CyberDrain.
.DESCRIPTION
    Retrieves the custom baselines requested from CyberDrain through the Managed Baselines integration, with their
    status, via the CIPP API endpoint /api/ListManagedBaselineRequests. With -RequestId it returns exactly what was
    sent to CyberDrain for that request; adding -IncludeBaseline returns the baseline CyberDrain delivered, in the
    shape the baseline editor loads. Not tenant-scoped.
.PARAMETER RequestId
    The id of one request (requestId on the list rows).
.PARAMETER IncludeBaseline
    With -RequestId, return the baseline CyberDrain delivered for that request instead of what was sent.
.EXAMPLE
    Get-CIPPManagedBaselineRequests
.EXAMPLE
    Get-CIPPManagedBaselineRequests -RequestId '<requestId>' -IncludeBaseline
#>
function Get-CIPPManagedBaselineRequests {
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory = $true, ParameterSetName = 'Request')]
        [string]$RequestId,

        [Parameter(Mandatory = $false, ParameterSetName = 'Request')]
        [switch]$IncludeBaseline
    )

    Write-Verbose 'Getting managed baseline requests'

    $endpoint = '/api/ListManagedBaselineRequests'
    $params = @{
        requestId       = $RequestId
        includeBaseline = $IncludeBaseline.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
