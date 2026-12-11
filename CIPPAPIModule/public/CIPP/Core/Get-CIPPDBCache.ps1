<#
.SYNOPSIS
    Retrieves cached tenant data from the CIPP reporting database (CippReportingDB).

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListDBCache.

.PARAMETER Type
    The cache collection to retrieve (e.g. Users, Groups, Mailboxes, Devices).
    Omit it, or pass '_availableTypes', to get the list of collections cached for the tenant. Pass '_shape' to get every collection's row count and fields.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query, or 'AllTenants'.

.PARAMETER CountsOnly
    Optional. Returns one row per tenant per collection with only the record count and when it was last cached. Combine with -Type to restrict it to one collection.

.PARAMETER Select
    Optional. Top-level fields to keep on each record; everything else is dropped. A kept field keeps its entire subtree.

.PARAMETER Top
    Optional. Return at most this many records. For AllTenants this is a global cap across all tenants, unless -GroupBy Tenant is set, in which case it caps the records within each tenant.

.PARAMETER LatestOnly
    Optional. Keeps only the newest record per tenant, ranked by -DateField (or an auto-detected date field).

.PARAMETER GroupBy
    Optional. 'Tenant' returns one { Tenant, Count, Records } bucket per tenant instead of a flat list.

.PARAMETER DateField
    Optional. The record field -LatestOnly ranks by. Omit to auto-detect.

.EXAMPLE
    Get-CIPPDBCache -CustomerTenantID 'contoso.onmicrosoft.com'
    Lists the cache collections available for the tenant.

.EXAMPLE
    Get-CIPPDBCache -Type 'Users' -CustomerTenantID 'contoso.onmicrosoft.com' -Select 'id', 'displayName', 'userPrincipalName' -Top 10
    Returns the first 10 cached users with only three fields.

.EXAMPLE
    Get-CIPPDBCache -CustomerTenantID 'AllTenants' -CountsOnly
    Returns the record count and last refresh time of every collection for every tenant.

.EXAMPLE
    Get-CIPPDBCache -Type 'SecureScore' -CustomerTenantID 'AllTenants' -LatestOnly -DateField 'createdDateTime' -GroupBy 'Tenant'
    Returns the newest Secure Score snapshot per tenant, grouped by tenant.
#>
function Get-CIPPDBCache {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$CountsOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$Select,

        [Parameter(Mandatory = $false)]
        [int]$Top,

        [Parameter(Mandatory = $false)]
        [switch]$LatestOnly,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Tenant')]
        [string]$GroupBy,

        [Parameter(Mandatory = $false)]
        [string]$DateField

    )

    Write-Verbose 'Retrieving ListDBCache from the CIPP API'

    $endpoint = '/api/ListDBCache'
    $params = @{
        type                       = $Type
        tenantFilter               = $CustomerTenantID
    }
    if ($CountsOnly.IsPresent) { $params['countsOnly'] = $true }
    if ($PSBoundParameters.ContainsKey('Select')) { $params['select'] = $Select -join ',' }
    if ($PSBoundParameters.ContainsKey('Top')) { $params['top'] = $Top }
    if ($LatestOnly.IsPresent) { $params['latestOnly'] = $true }
    if ($PSBoundParameters.ContainsKey('GroupBy')) { $params['groupBy'] = $GroupBy }
    if ($PSBoundParameters.ContainsKey('DateField')) { $params['dateField'] = $DateField }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
