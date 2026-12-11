<#
.SYNOPSIS
    Lists JIT Role Templates.
.DESCRIPTION
    Lists JIT Role Templates, named allow-lists of directory roles used to restrict which roles a CIPP custom role
    may assign via JIT Admin, via the CIPP API endpoint /api/ListJITRoleTemplates.
.PARAMETER GUID
    Return only the template with this GUID.
.EXAMPLE
    Get-CIPPJITRoleTemplates
.EXAMPLE
    Get-CIPPJITRoleTemplates -GUID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
#>
function Get-CIPPJITRoleTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$GUID
    )

    Write-Verbose 'Getting JIT role templates'

    $endpoint = '/api/ListJITRoleTemplates'
    $params = @{
        GUID = $GUID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
