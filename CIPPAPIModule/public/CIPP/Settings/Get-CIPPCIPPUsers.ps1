<#
.SYNOPSIS
    Lists CIPP platform users and their role assignments from the allowedUsers table.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListCIPPUsers. Returns an object with Users and AvailableRoles. Requires SuperAdmin access.

.EXAMPLE
    Get-CIPPCIPPUsers
#>
function Get-CIPPCIPPUsers {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Retrieving ListCIPPUsers from the CIPP API'

    $endpoint = '/api/ListCIPPUsers'

    Invoke-CIPPRestMethod -Endpoint $endpoint
}
