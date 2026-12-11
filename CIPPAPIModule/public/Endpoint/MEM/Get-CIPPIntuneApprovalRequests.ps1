<#
.SYNOPSIS
    Lists Intune multi-admin approval requests.
.DESCRIPTION
    Retrieves the multi-admin approval (MAA) requests raised in a tenant via the CIPP API endpoint
    /api/ListIntuneApprovalRequests. When an access policy protects a resource type, Intune defers the change and
    records it here until a second administrator approves it.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER PendingOnly
    Only return requests still waiting on a decision. Without it the history is included too.
.EXAMPLE
    Get-CIPPIntuneApprovalRequests -CustomerTenantID 'contoso.onmicrosoft.com' -PendingOnly
#>
function Get-CIPPIntuneApprovalRequests {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$PendingOnly
    )

    Write-Verbose "Getting Intune approval requests for tenant $CustomerTenantID"

    $endpoint = '/api/ListIntuneApprovalRequests'
    $params = @{
        tenantFilter = $CustomerTenantID
        PendingOnly  = $PendingOnly.IsPresent
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
