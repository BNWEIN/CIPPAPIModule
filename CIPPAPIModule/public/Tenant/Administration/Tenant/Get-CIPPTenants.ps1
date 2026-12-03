<#
.SYNOPSIS
Retrieves a list of CIPP tenants.

.DESCRIPTION
The Get-CIPPTenants function retrieves a list of CIPP tenants based on the specified parameters. It makes a REST API call to the "/api/listtenants" endpoint and returns the result.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant. This parameter is optional.

.PARAMETER Search
Fuzzy, case-insensitive substring lookup across displayName, defaultDomainName, initialDomainName and customerId. Supports '*' wildcards. Use it when you don't know the exact domain.

.PARAMETER ClearCache
Clears the tenant cache for the whole CIPP instance and queues a tenant refresh instead of returning the tenant list. Returns a Results message. Cannot be combined with -CustomerTenantID: the backend has no per-tenant cache clear.

.PARAMETER TenantsOnly
Only used with -ClearCache. Pass $false to also clear all cached table data; when omitted, only the tenant list cache is cleared.

.PARAMETER TriggerRefresh
Re-reads the tenant given in -CustomerTenantID, or queues a refresh of all tenants when omitted. Returns a Results message instead of the tenant list.

.EXAMPLE
Get-CIPPTenants -Search "contoso"
Retrieves the tenants whose name, domain or ID contains "contoso".

.EXAMPLE
Get-CIPPTenants -ClearCache
Clears the tenant cache and queues a tenant refresh.

.EXAMPLE
Get-CIPPTenants -ClearCache -TenantsOnly $false
Clears the tenant cache and all cached table data, then queues a tenant refresh.

#>
function Get-CIPPTenants {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$Search,
        [Parameter(Mandatory = $false)]
        [switch]$ClearCache,
        [Parameter(Mandatory = $false)]
        [bool]$TenantsOnly,
        [Parameter(Mandatory = $false)]
        [switch]$TriggerRefresh
    )

    Write-Verbose 'Getting Tenants'
    $endpoint = '/api/ListTenants'

    if ($ClearCache) {
        if ($PSBoundParameters.ContainsKey('CustomerTenantID')) {
            throw 'Parameter combination is not valid. -ClearCache clears the tenant cache for the whole instance and cannot be scoped with -CustomerTenantID.'
        }
        $body = @{
            ClearCache = $true
        }
        if ($PSBoundParameters.ContainsKey('TenantsOnly')) { $body.TenantsOnly = $TenantsOnly }
        return Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
    }

    $params = @{
        tenantFilter = $CustomerTenantID
    }

    if ($PSBoundParameters.ContainsKey('Search')) {
        $params.Search = $Search
    }

    if ($TriggerRefresh) {
        $params.TriggerRefresh = 'true'
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
