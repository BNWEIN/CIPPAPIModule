<#
.SYNOPSIS
    Lists guest users with a lifecycle status.
.DESCRIPTION
    Lists all guest accounts in a tenant with a computed lifecycle status (Active, Pending Acceptance, Stale,
    Never Signed In, Disabled, or Unknown when the tenant cannot report sign-ins), via the CIPP API endpoint
    /api/ListGuestUsers.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID), or 'AllTenants' (always served from the reporting database cache).
.PARAMETER StaleDays
    Days without any sign-in before an enabled guest is considered stale. Defaults to 90 server-side.
.PARAMETER UseReportDB
    Serve from the reporting database cache instead of live Graph.
.EXAMPLE
    Get-CIPPGuestUsers -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPGuestUsers -CustomerTenantID 'contoso.onmicrosoft.com' -StaleDays 30 -UseReportDB
#>
function Get-CIPPGuestUsers {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [int]$StaleDays,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting guest users for tenant $CustomerTenantID"

    $endpoint = '/api/ListGuestUsers'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    # An empty or 0 staleDays would mark every guest stale, so only send it when given
    if ($PSBoundParameters.ContainsKey('StaleDays')) { $params['staleDays'] = $StaleDays }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
