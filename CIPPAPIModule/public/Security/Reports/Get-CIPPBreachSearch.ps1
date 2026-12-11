<#
.SYNOPSIS
Queues a breach search for a tenant.

.DESCRIPTION
The Get-CIPPBreachSearch function queues a Have I Been Pwned breach search for a tenant through the CIPP API endpoint /api/ExecBreachSearch. The search runs as a background job that can take up to 24 hours: this returns as soon as it is queued, not with the results. Read the results with Get-CIPPBreachesTenant.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

.EXAMPLE
Get-CIPPBreachSearch -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
Queues a breach search for the specified tenant.

.NOTES
Requires appropriate permissions to access security breach information.
#>

function Get-CIPPBreachSearch {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Queueing breach search for tenant $CustomerTenantID"

    $endpoint = '/api/ExecBreachSearch'
    $body = @{
        tenantFilter = $CustomerTenantID
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}