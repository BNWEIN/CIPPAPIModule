<#
.SYNOPSIS
    Gets the SharePoint permissions report for a tenant.
.DESCRIPTION
    Compiles the SharePoint permissions report from cached data via the CIPP API endpoint /api/ListSharePointPermissions:
    the scan summary, oversharing signals (broad claims, external grants, direct Full Control, libraries with unique
    permissions), chart datasets and the individual permission assignments. No live enumeration is performed; the
    data comes from the SharePointPermissions cache.
.PARAMETER CustomerTenantID
    The tenant to report on (domain or GUID).
.EXAMPLE
    Get-CIPPSharePointPermissions -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPSharePointPermissions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting the SharePoint permissions report for $CustomerTenantID"

    $endpoint = '/api/ListSharePointPermissions'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
