<#
.SYNOPSIS
Gets tenant allow/block list items.

.DESCRIPTION
The Get-CIPPTenantAllowBlockList function retrieves all allow/block list items for a tenant, including senders, URLs, and file hashes.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

.PARAMETER UseReportDB
Read the entries from the CIPP reporting database cache instead of live Exchange. Much faster, especially for many tenants. AllTenants is always served from the cache.

.EXAMPLE
Get-CIPPTenantAllowBlockList -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
Returns all allow/block list entries (senders, URLs, and file hashes) for the specified tenant.

.EXAMPLE
Get-CIPPTenantAllowBlockList -CustomerTenantID "12345678-1234-1234-1234-1234567890AB" -UseReportDB
Returns the cached allow/block list entries for the specified tenant from the reporting database.

.NOTES
Requires Exchange.SpamFilter.Read permissions.
Returns items for three list types:
- Sender: Email addresses and domains
- Url: Web addresses
- FileHash: File hashes for malware detection
#>

function Get-CIPPTenantAllowBlockList {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting tenant allow/block list items for tenant $CustomerTenantID"

    $endpoint = '/api/ListTenantAllowBlockList'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($UseReportDB.IsPresent) { $params['UseReportDB'] = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET
}