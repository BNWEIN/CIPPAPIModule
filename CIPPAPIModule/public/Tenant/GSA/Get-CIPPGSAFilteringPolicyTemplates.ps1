<#
.SYNOPSIS
    Gets the saved Global Secure Access web content filtering policy templates.
.DESCRIPTION
    Calls the /api/ListGSAFilteringPolicyTemplates endpoint. Returns the saved web content filtering policy
    templates (name, action and rules), or one template when -GUID is given.
.PARAMETER GUID
    Return only this template.
.EXAMPLE
    Get-CIPPGSAFilteringPolicyTemplates
.EXAMPLE
    Get-CIPPGSAFilteringPolicyTemplates -GUID '3c2b1a09-8f7e-4d6c-9b5a-4e3d2c1b0a9f'
#>
function Get-CIPPGSAFilteringPolicyTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GUID
    )

    Write-Verbose 'Getting Global Secure Access filtering policy templates'

    $endpoint = '/api/ListGSAFilteringPolicyTemplates'
    $params = @{
        GUID = $GUID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
