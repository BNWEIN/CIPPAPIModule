# Get-CIPPCommunityRepoTemplates
## SYNOPSIS
Lists the templates available in the community repositories, or previews one template file.
## DESCRIPTION
Calls /api/ListCommunityRepoTemplates. Without -Path it returns Results (one catalog item per
template file, flagged Imported / UpdateAvailable against the templates already in CIPP) and
Metadata (Warnings, latest commit per repository). With -Path it returns the contents of that
single file from the repository given by -FullName.
# PARAMETERS

## **-FullName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Repository full name (owner/repo), as returned by Get-CIPPCommunityRepos. Limits the catalog to that repository; required together with -Path.

  ## **-Path**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Path of one file in the repository to preview instead of listing the catalog.

  ## **-Branch**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Branch to read the -Path file from. Defaults to main server-side; only used with -Path.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCommunityRepoTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCommunityRepoTemplates -FullName 'KelvinTegelaar/CIPP-Templates' -Path 'CATemplate/Block legacy auth.json'
```
