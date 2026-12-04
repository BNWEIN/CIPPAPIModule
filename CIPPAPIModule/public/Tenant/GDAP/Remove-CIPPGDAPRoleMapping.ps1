<#
.SYNOPSIS
    Removes a GDAP role mapping from CIPP.
.DESCRIPTION
    Deletes a GDAP role-to-group mapping from CIPP's GDAPRoles table via the CIPP API endpoint
    /api/ExecDeleteGDAPRoleMapping. The security group itself is not deleted.
.PARAMETER GroupId
    ID of the mapped security group (the mapping's RowKey, see Get-CIPPGDAPRoles).
.EXAMPLE
    Remove-CIPPGDAPRoleMapping -GroupId '12345678-1234-1234-1234-1234567890ab'
#>
function Remove-CIPPGDAPRoleMapping {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$GroupId
    )

    Write-Verbose "Removing GDAP role mapping for group $GroupId"

    $endpoint = '/api/ExecDeleteGDAPRoleMapping'
    $body = @{
        GroupId = $GroupId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
