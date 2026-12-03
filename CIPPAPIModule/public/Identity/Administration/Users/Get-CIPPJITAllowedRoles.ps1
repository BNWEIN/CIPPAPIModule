<#
.SYNOPSIS
    Gets the directory roles the calling user may assign via JIT Admin.
.DESCRIPTION
    Returns the directory roles the calling user (the API client) is permitted to assign via JIT Admin, based on
    the JIT Role Template(s) attached to its CIPP custom role(s), via the CIPP API endpoint /api/ListJITAllowedRoles.
    Restricted = false means the full role catalog is available.
.EXAMPLE
    Get-CIPPJITAllowedRoles
#>
function Get-CIPPJITAllowedRoles {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting the roles the caller may assign via JIT Admin'

    $endpoint = '/api/ListJITAllowedRoles'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
