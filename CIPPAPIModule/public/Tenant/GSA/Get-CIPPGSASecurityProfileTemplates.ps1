<#
.SYNOPSIS
    Gets the saved Global Secure Access security profile templates.
.DESCRIPTION
    Calls the /api/ListGSASecurityProfileTemplates endpoint. Returns the saved security profile templates
    (priority, state and linked filtering policy templates), or one template when -GUID is given.
.PARAMETER GUID
    Return only this template.
.EXAMPLE
    Get-CIPPGSASecurityProfileTemplates
.EXAMPLE
    Get-CIPPGSASecurityProfileTemplates -GUID '3c2b1a09-8f7e-4d6c-9b5a-4e3d2c1b0a9f'
#>
function Get-CIPPGSASecurityProfileTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GUID
    )

    Write-Verbose 'Getting Global Secure Access security profile templates'

    $endpoint = '/api/ListGSASecurityProfileTemplates'
    $params = @{
        GUID = $GUID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
