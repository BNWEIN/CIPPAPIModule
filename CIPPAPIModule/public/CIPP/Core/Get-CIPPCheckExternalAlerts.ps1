<#
.SYNOPSIS
Checks external alerts for CIPP extensions.

.DESCRIPTION
The Get-CIPPCheckExternalAlerts function checks for external alerts related to CIPP extensions.
This is used to monitor the health and status of configured extensions.

.PARAMETER CustomerTenantID
Optional. Returns only the alerts for this tenant (default domain). Omit it, or pass 'AllTenants', to return the alerts for every tenant.

.EXAMPLE
Get-CIPPCheckExternalAlerts
Retrieves all external alerts for configured CIPP extensions.

.EXAMPLE
Get-CIPPCheckExternalAlerts -CustomerTenantID 'contoso.onmicrosoft.com'
Retrieves the external alerts for a single tenant.

.NOTES
This function is used for monitoring extension health and connectivity.
#>

function Get-CIPPCheckExternalAlerts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID
    )

    Write-Verbose 'Checking external alerts'

    $endpoint = '/api/ListCheckExtAlerts'
    $params = @{}
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $params['tenantFilter'] = $CustomerTenantID }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}

