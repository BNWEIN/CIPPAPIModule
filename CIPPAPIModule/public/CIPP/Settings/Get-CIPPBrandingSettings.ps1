<#
.SYNOPSIS
    Retrieves the report branding settings.
.DESCRIPTION
    Calls /api/ListBrandingSettings: colours, the selected logo and cover image, footer and watermark
    text. Returns nothing when branding cannot be loaded (the API then falls back to the defaults).
.PARAMETER IncludeGallery
    Also return every uploaded logo and cover (logoUploads / coverUploads), not just the selected
    ones. Can make the response several MB.
.EXAMPLE
    Get-CIPPBrandingSettings
.EXAMPLE
    Get-CIPPBrandingSettings -IncludeGallery
#>
function Get-CIPPBrandingSettings {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeGallery
    )

    Write-Verbose 'Getting branding settings'

    $endpoint = '/api/ListBrandingSettings'
    $params = @{
        includeGallery = $IncludeGallery.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
