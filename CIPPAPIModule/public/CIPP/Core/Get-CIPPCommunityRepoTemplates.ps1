<#
.SYNOPSIS
    Lists the templates available in the community repositories, or previews one template file.
.DESCRIPTION
    Calls /api/ListCommunityRepoTemplates. Without -Path it returns Results (one catalog item per
    template file, flagged Imported / UpdateAvailable against the templates already in CIPP) and
    Metadata (Warnings, latest commit per repository). With -Path it returns the contents of that
    single file from the repository given by -FullName.
.PARAMETER FullName
    Repository full name (owner/repo), as returned by Get-CIPPCommunityRepos. Limits the catalog to
    that repository; required together with -Path.
.PARAMETER Path
    Path of one file in the repository to preview instead of listing the catalog.
.PARAMETER Branch
    Branch to read the -Path file from. Defaults to main server-side; only used with -Path.
.EXAMPLE
    Get-CIPPCommunityRepoTemplates
.EXAMPLE
    Get-CIPPCommunityRepoTemplates -FullName 'KelvinTegelaar/CIPP-Templates' -Path 'CATemplate/Block legacy auth.json'
#>
function Get-CIPPCommunityRepoTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$FullName,

        [Parameter(Mandatory = $false)]
        [string]$Path,

        [Parameter(Mandatory = $false)]
        [string]$Branch
    )

    if ($Path -and -not $FullName) {
        throw '-Path needs -FullName: the file is read from that repository.'
    }

    Write-Verbose 'Getting community repository templates'

    $endpoint = '/api/ListCommunityRepoTemplates'
    $params = @{
        FullName = $FullName
        Path     = $Path
        Branch   = $Branch
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
