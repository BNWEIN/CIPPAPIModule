# Get-CIPPCommunityRepos
## SYNOPSIS
Retrieves a list of community repositories and adds them to the database if they are missing.
## DESCRIPTION
The Get-CIPPCommunityRepos function retrieves a list of community repositories and adds them to the database if they are missing.
# PARAMETERS

## **-WriteAccess**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Returns only the repositories CIPP has write access to. The built-in defaults are not seeded on this call.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCommunityRepos
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCommunityRepos -WriteAccess
```

