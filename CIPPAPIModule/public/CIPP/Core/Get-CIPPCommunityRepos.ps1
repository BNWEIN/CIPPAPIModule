<#
.SYNOPSIS
Retrieves a list of community repositories and adds them to the database if they are missing.

.DESCRIPTION
The Get-CIPPCommunityRepos function retrieves a list of community repositories and adds them to the database if they are missing.

.PARAMETER WriteAccess
Optional. Returns only the repositories CIPP has write access to. The built-in defaults are not seeded on this call.

.EXAMPLE
Get-CIPPCommunityRepos
Retrieves the community repositories

.EXAMPLE
Get-CIPPCommunityRepos -WriteAccess
Retrieves only the community repositories CIPP can write to.

.NOTES
Requires appropriate permissions to access repository information.
#>

function Get-CIPPCommunityRepos {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [switch]$WriteAccess
    )

    Write-Verbose 'Getting Community Repositories'
    $endpoint = '/api/ListCommunityRepos'
    $params = @{
    }
    if ($WriteAccess.IsPresent) { $params['WriteAccess'] = $true }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
