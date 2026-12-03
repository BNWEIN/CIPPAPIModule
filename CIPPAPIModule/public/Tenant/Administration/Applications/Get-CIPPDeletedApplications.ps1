<#
.SYNOPSIS
    Lists the app registrations and enterprise apps deleted in the last 30 days.
.DESCRIPTION
    Calls the /api/ListDeletedApplications endpoint. Lists the app registrations and enterprise apps
    (service principals) Entra can still restore. Each row has the days left before Entra removes it for
    good, and whether the matching app registration or enterprise app is deleted too: restoring one does
    not restore the other.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPDeletedApplications -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPDeletedApplications {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting deleted applications for tenant $CustomerTenantID"

    $endpoint = '/api/ListDeletedApplications'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
