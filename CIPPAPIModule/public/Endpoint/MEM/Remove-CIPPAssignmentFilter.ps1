<#
.SYNOPSIS
    Deletes an Intune assignment filter.
.DESCRIPTION
    Deletes an Intune assignment filter via the CIPP API endpoint ExecAssignmentFilter (Action Delete, its only action).
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER FilterID
    The id of the assignment filter to delete.
.EXAMPLE
    Remove-CIPPAssignmentFilter -CustomerTenantID 'contoso.onmicrosoft.com' -FilterID '98765432-4321-4321-4321-0987654321ba'
#>
function Remove-CIPPAssignmentFilter {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$FilterID
    )

    Write-Verbose "Deleting assignment filter $FilterID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecAssignmentFilter'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $FilterID
        Action       = 'Delete'
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
