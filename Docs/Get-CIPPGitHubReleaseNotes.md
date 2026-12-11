# Get-CIPPGitHubReleaseNotes
## SYNOPSIS
Retrieves the CIPP release notes from GitHub.
## DESCRIPTION
The Get-CIPPGitHubReleaseNotes function retrieves release notes and metadata for the CyberDrain/CIPP GitHub repository (the repository is fixed server-side).
Results are cached for 24 hours, or 15 minutes when the running version has no release of its own yet.
# PARAMETERS

#### EXAMPLE 1
```powershell
PS > Get-CIPPGitHubReleaseNotes
```

