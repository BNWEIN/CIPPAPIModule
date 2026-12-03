# Get-CIPPBrandingPresets
## SYNOPSIS
Lists the named report branding presets.
## DESCRIPTION
Calls /api/ListBrandingPresets. Each preset holds colours, logo, cover image, footer and watermark
that a report template can use instead of the default branding.
# PARAMETERS

## **-IncludeImages**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Include the logo and cover image payloads (large). Without it only names, colours and text return.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBrandingPresets
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBrandingPresets -IncludeImages
```
