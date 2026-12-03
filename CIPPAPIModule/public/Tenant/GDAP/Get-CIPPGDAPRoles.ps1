<#
.SYNOPSIS
Retrieves the list of GDAP roles.

.DESCRIPTION
The Get-CIPPGDAPRoles function retrieves the list of GDAP (Granular delegated Admin Privileges ) roles by making a REST API call to the "/api/ListGDAPRoles" endpoint.

.PARAMETER Validate
Checks each role mapping against its partner tenant security group and adds GroupStatus and GroupStatusMessage to every mapping. Read-only.

.EXAMPLE
Get-CIPPGDAPRoles
Retrieves the list of GDAP roles.

.EXAMPLE
Get-CIPPGDAPRoles -Validate
Retrieves the list of GDAP roles with the state of each mapped security group.

#>

function Get-CIPPGDAPRoles {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [switch]$Validate
    )

    Write-Verbose 'Getting GDAP Role List'

    $endpoint = '/api/ListGDAPRoles'
    $params = @{}
    if ($Validate.IsPresent) { $params.validate = 'true' }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
