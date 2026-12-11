# Get-CIPPCustomScripts
## SYNOPSIS
Lists custom PowerShell scripts stored in CIPP.
## DESCRIPTION
Lists the custom PowerShell scripts stored in CIPP via the CIPP API endpoint /api/ListCustomScripts.
Without -ScriptGUID it returns the latest version of every script, sorted by name.
# PARAMETERS

## **-IncludeAllVersions**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
With -ScriptGUID, return every version of the script, newest first. Ignored without -ScriptGUID.

  ## **-ScriptGUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the script with this GUID (its latest version, or every version with -IncludeAllVersions).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCustomScripts
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPCustomScripts -ScriptGUID '1a39137e-dcba-4882-bceb-f95772dd8557' -IncludeAllVersions
```

