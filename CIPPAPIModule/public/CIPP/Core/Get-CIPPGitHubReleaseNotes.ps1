<#
.SYNOPSIS
Retrieves the CIPP release notes from GitHub.

.DESCRIPTION
The Get-CIPPGitHubReleaseNotes function retrieves release notes and metadata for the CyberDrain/CIPP GitHub repository (the repository is fixed server-side).
Results are cached for 24 hours, or 15 minutes when the running version has no release of its own yet.

.EXAMPLE
Get-CIPPGitHubReleaseNotes
Retrieves release notes for the CIPP repository.

.NOTES
The function returns up to 50 releases.
#>

function Get-CIPPGitHubReleaseNotes {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Retrieving GitHub release notes for CyberDrain/CIPP'

    $endpoint = '/api/ListGitHubReleaseNotes'

    Invoke-CIPPRestMethod -Endpoint $endpoint
}
