<#
.SYNOPSIS
Retrieves audit log searches for a specific customer.

.DESCRIPTION
The Get-CIPPAuditLogSearches function retrieves audit log searches for a specific customer identified by their tenant ID.

.PARAMETER CustomerTenantID
The tenant ID of the customer for whom to retrieve the audit log searches.

.PARAMETER SearchId
The ID of the search to retrieve results for. Used with -Type 'SearchResults'.

.PARAMETER Days
The number of days of CIPP's own audit log searches to list. Only applies when Type is omitted; defaults to 1 server-side.

.PARAMETER Type
What to retrieve: 'Searches' lists the tenant's Microsoft 365 audit log searches, 'SearchResults' returns the results of the search given by -SearchId.
Omit it to list the audit log searches CIPP ran in the last -Days days.

.EXAMPLE
Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Days 7
Lists the audit log searches CIPP ran in the last 7 days.

.EXAMPLE
Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Type "Searches"
Retrieves the audit log searches for the customer with the tenant ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPAuditLogSearches -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -SearchId "12345" -Type "SearchResults"
Retrieves the results of the audit log search with ID "12345" for the customer with the tenant ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.NOTES
Requires appropriate permissions to access audit log information.
#>

function Get-CIPPAuditLogSearches {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$SearchId,

        [Parameter(Mandatory = $false)]
        [int]$Days,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Searches', 'SearchResults')]
        [string]$Type
    )

    Write-Verbose "Getting Audit Log Searches for customer: $CustomerTenantID"
    $endpoint = '/api/ListAuditLogSearches'
    $params = @{
        tenantFilter = $CustomerTenantID
        SearchId     = $SearchId
        Type         = $Type
    }
    if ($PSBoundParameters.ContainsKey('Days')) { $params['Days'] = $Days }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}