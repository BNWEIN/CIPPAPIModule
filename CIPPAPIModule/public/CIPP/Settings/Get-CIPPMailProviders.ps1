<#
.SYNOPSIS
    Lists the mail providers the Domain Analyser can detect.
.DESCRIPTION
    Calls /api/ListMailProviders. Returns the built-in and custom mail providers with their MX, SPF and
    DKIM matching patterns, and whether a custom provider overrides a built-in one.
.PARAMETER IncludeUnknown
    Add the Unknown provider, the value the Domain Analyser stores when no provider matches.
.EXAMPLE
    Get-CIPPMailProviders
.EXAMPLE
    Get-CIPPMailProviders -IncludeUnknown
#>
function Get-CIPPMailProviders {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeUnknown
    )

    Write-Verbose 'Getting mail providers'

    $endpoint = '/api/ListMailProviders'
    $params = @{
        includeUnknown = $IncludeUnknown.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
