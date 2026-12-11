<#
.SYNOPSIS
    Gets the implementation guide for a managed baseline.
.DESCRIPTION
    Retrieves the implementation guide CyberDrain ships with a managed baseline via the CIPP API endpoint
    /api/ListManagedBaselineGuide: an overview, and per stage the guidance, the communication examples and the
    standards in it. Identify the baseline with exactly one of -Id, -RequestId or -Guid. Not tenant-scoped.
.PARAMETER Id
    The id of a baseline CyberDrain publishes (id on Get-CIPPManagedBaselineTemplates rows).
.PARAMETER RequestId
    The id of a custom baseline request (requestId on Get-CIPPManagedBaselineRequests rows).
.PARAMETER Guid
    The GUID of a managed baseline already added to this instance (GUID on Get-CIPPBaselines rows).
.EXAMPLE
    Get-CIPPManagedBaselineGuide -Id '<id>'
.EXAMPLE
    Get-CIPPManagedBaselineGuide -Guid '7c4d1d55-0a4f-4c1e-9b7e-2f3b0b8e6a11'
#>
function Get-CIPPManagedBaselineGuide {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true, ParameterSetName = 'Id')]
        [string]$Id,

        [Parameter(Mandatory = $true, ParameterSetName = 'RequestId')]
        [string]$RequestId,

        [Parameter(Mandatory = $true, ParameterSetName = 'Guid')]
        [string]$Guid
    )

    Write-Verbose "Getting managed baseline guide by $($PSCmdlet.ParameterSetName)"

    $endpoint = '/api/ListManagedBaselineGuide'
    $params = @{
        id        = $Id
        requestId = $RequestId
        GUID      = $Guid
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
