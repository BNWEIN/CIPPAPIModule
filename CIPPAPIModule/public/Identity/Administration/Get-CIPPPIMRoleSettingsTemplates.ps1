<#
.SYNOPSIS
    Lists saved PIM role settings templates.
.DESCRIPTION
    Lists saved Privileged Identity Management role settings templates, via the CIPP API endpoint
    /api/ListPIMRoleSettingsTemplates. A template names a set of roles and the activation, eligibility, assignment,
    approval and notification rules to enforce on them; the PIMRoleSettings standard deploys a template to tenants.
    Each row is graded against the secure floor (meetsSecureFloor, floorIssues).
.PARAMETER GUID
    Return only the template with this GUID.
.EXAMPLE
    Get-CIPPPIMRoleSettingsTemplates
.EXAMPLE
    Get-CIPPPIMRoleSettingsTemplates -GUID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
#>
function Get-CIPPPIMRoleSettingsTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GUID
    )

    Write-Verbose 'Getting PIM role settings templates'

    $endpoint = '/api/ListPIMRoleSettingsTemplates'
    $params = @{
        GUID = $GUID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
