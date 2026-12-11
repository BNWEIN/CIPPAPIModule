<#
.SYNOPSIS
    Lists the saved enrollment restriction templates.
.DESCRIPTION
    Retrieves the CIPP enrollment (device type) restriction templates with their platform settings, priority and
    assignment via the CIPP API endpoint /api/ListEnrollmentRestrictionTemplates. These are CIPP templates, not a
    tenant's deployed restrictions.
.PARAMETER ID
    GUID of a single template to return; omit for all templates.
.EXAMPLE
    Get-CIPPEnrollmentRestrictionTemplates
.EXAMPLE
    Get-CIPPEnrollmentRestrictionTemplates -ID '3f1c2b4a-0000-0000-0000-000000000000'
#>
function Get-CIPPEnrollmentRestrictionTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ID
    )

    Write-Verbose 'Getting enrollment restriction templates'

    $endpoint = '/api/ListEnrollmentRestrictionTemplates'
    $params = @{
        ID = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
