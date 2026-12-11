# Get-CIPPBrandingSettings
## SYNOPSIS
Retrieves the report branding settings.
## DESCRIPTION
Calls /api/ListBrandingSettings: colours, the selected logo and cover image, footer and watermark
text. Returns nothing when branding cannot be loaded (the API then falls back to the defaults).
# PARAMETERS

## **-IncludeGallery**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Also return every uploaded logo and cover (logoUploads / coverUploads), not just the selected ones. Can make the response several MB.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBrandingSettings
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBrandingSettings -IncludeGallery
```
