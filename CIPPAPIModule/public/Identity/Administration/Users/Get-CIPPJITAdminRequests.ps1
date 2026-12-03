<#
.SYNOPSIS
    Lists JIT Admin approval requests.
.DESCRIPTION
    Lists JIT Admin requests that went through the approval flow, with their decisions and whether the calling user
    can approve them, via the CIPP API endpoint /api/ListJITAdminRequests.
.PARAMETER CustomerTenantID
    The tenant to read (domain), or 'AllTenants'.
.EXAMPLE
    Get-CIPPJITAdminRequests -CustomerTenantID 'AllTenants'
#>
function Get-CIPPJITAdminRequests {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting JIT Admin requests for tenant $CustomerTenantID"

    $endpoint = '/api/ListJITAdminRequests'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
