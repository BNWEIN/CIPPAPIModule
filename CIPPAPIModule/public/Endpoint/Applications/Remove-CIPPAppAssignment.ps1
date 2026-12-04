<#
.SYNOPSIS
    Removes one assignment from an Intune app.
.DESCRIPTION
    Removes a single assignment from an Intune app and keeps the rest, via the CIPP API endpoint ExecRemoveAppAssignment.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER AppID
    Intune app id.
.PARAMETER AssignmentID
    Id of the assignment to remove.
.EXAMPLE
    Remove-CIPPAppAssignment -CustomerTenantID 'contoso.onmicrosoft.com' -AppID '98765432-4321-4321-4321-0987654321ba' -AssignmentID '12345678-1234-1234-1234-1234567890ab_0_0'
#>
function Remove-CIPPAppAssignment {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$AppID,

        [Parameter(Mandatory = $true)]
        [string]$AssignmentID
    )

    Write-Verbose "Removing assignment $AssignmentID from app $AppID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecRemoveAppAssignment'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $AppID
        AssignmentId = $AssignmentID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
