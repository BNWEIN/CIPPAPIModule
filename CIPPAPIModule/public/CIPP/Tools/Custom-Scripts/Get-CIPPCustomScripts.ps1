<#
.SYNOPSIS
    Lists custom PowerShell scripts stored in CIPP.
.DESCRIPTION
    Lists the custom PowerShell scripts stored in CIPP via the CIPP API endpoint /api/ListCustomScripts.
    Without -ScriptGUID it returns the latest version of every script, sorted by name.
.PARAMETER ScriptGUID
    Return only the script with this GUID (its latest version, or every version with -IncludeAllVersions).
.PARAMETER IncludeAllVersions
    With -ScriptGUID, return every version of the script, newest first. Ignored without -ScriptGUID.
.EXAMPLE
    Get-CIPPCustomScripts
.EXAMPLE
    Get-CIPPCustomScripts -ScriptGUID '1a39137e-dcba-4882-bceb-f95772dd8557' -IncludeAllVersions
#>
function Get-CIPPCustomScripts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeAllVersions,

        [Parameter(Mandatory = $false)]
        [string]$ScriptGUID
    )

    Write-Verbose 'Getting custom scripts'

    $endpoint = '/api/ListCustomScripts'
    $params = @{
        ScriptGuid = $ScriptGUID
    }
    # Sent only when set: the backend casts the value to [bool], so even 'False' would mean all versions
    if ($IncludeAllVersions) { $params.IncludeAllVersions = $true }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
