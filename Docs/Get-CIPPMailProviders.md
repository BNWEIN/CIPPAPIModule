# Get-CIPPMailProviders
## SYNOPSIS
Lists the mail providers the Domain Analyser can detect.
## DESCRIPTION
Calls /api/ListMailProviders. Returns the built-in and custom mail providers with their MX, SPF and
DKIM matching patterns, and whether a custom provider overrides a built-in one.
# PARAMETERS

## **-IncludeUnknown**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Add the Unknown provider, the value the Domain Analyser stores when no provider matches.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMailProviders
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPMailProviders -IncludeUnknown
```
