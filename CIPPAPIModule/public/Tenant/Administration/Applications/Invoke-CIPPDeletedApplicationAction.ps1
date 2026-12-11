<#
.SYNOPSIS
    Restores or permanently deletes a deleted application.
.DESCRIPTION
    Restores or permanently deletes a deleted app registration or enterprise app (service principal) via the
    CIPP API endpoint /api/ExecDeletedApplication. Other deleted object kinds (users, groups) are refused.
    Restoring an app registration does not restore its enterprise app or the other way round.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID). Must be a single tenant.
.PARAMETER ID
    Object ID of the deleted application or service principal (see Get-CIPPDeletedApplications).
.PARAMETER Action
    Restore or Delete (permanent).
.EXAMPLE
    Invoke-CIPPDeletedApplicationAction -CustomerTenantID 'contoso.onmicrosoft.com' -ID '12345678-1234-1234-1234-1234567890ab' -Action Restore
#>
function Invoke-CIPPDeletedApplicationAction {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Restore', 'Delete')]
        [string]$Action
    )

    Write-Verbose "Running $Action on deleted application $ID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecDeletedApplication'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
        Action       = $Action
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
