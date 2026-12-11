<#
.SYNOPSIS
    Gets a Safe Links policy template.
.DESCRIPTION
    Gets one stored Safe Links policy template by its GUID via the CIPP API endpoint
    /api/ListSafeLinksPolicyTemplateDetails. The template is in the Results property.
.PARAMETER ID
    GUID of the template.
.EXAMPLE
    Get-CIPPSafeLinksPolicyTemplateDetails -ID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
#>
function Get-CIPPSafeLinksPolicyTemplateDetails {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$ID
    )

    Write-Verbose "Getting Safe Links policy template $ID"

    $endpoint = '/api/ListSafeLinksPolicyTemplateDetails'
    $params = @{
        ID = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
