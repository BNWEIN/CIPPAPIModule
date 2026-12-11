<#
.SYNOPSIS
    Lists the named report branding presets.
.DESCRIPTION
    Calls /api/ListBrandingPresets. Each preset holds colours, logo, cover image, footer and watermark
    that a report template can use instead of the default branding.
.PARAMETER IncludeImages
    Include the logo and cover image payloads (large). Without it only names, colours and text return.
.EXAMPLE
    Get-CIPPBrandingPresets
.EXAMPLE
    Get-CIPPBrandingPresets -IncludeImages
#>
function Get-CIPPBrandingPresets {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeImages
    )

    Write-Verbose 'Getting branding presets'

    $endpoint = '/api/ListBrandingPresets'
    $params = @{}
    # The backend casts the raw string to [bool], so any value (even 'False') turns images on
    if ($IncludeImages) { $params.includeImages = 'true' }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
