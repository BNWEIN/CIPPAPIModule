<#
.SYNOPSIS
    Lists GDAP delegated admin relationships with customer tenants, with optional filtering by relationship ID or OData f.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListGDAPRelationships.

.PARAMETER ID
    The relationship ID to return. Returns that single relationship instead of the list.

.PARAMETER Filter
    OData filter applied to the relationship list (sent as $filter), for example "status eq 'active'".

.PARAMETER Top
    Page size of the Graph request (sent as $top). Defaults to 300 server-side. CIPP follows the paging, so it does not limit the number of relationships returned.

.EXAMPLE
    Get-CIPPGDAPRelationships

.EXAMPLE
    Get-CIPPGDAPRelationships -ID '<ID>'

.EXAMPLE
    Get-CIPPGDAPRelationships -Filter "status eq 'active'" -Top 50
#>
function Get-CIPPGDAPRelationships {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ID,

        [Parameter(Mandatory = $false)]
        [string]$Filter,

        [Parameter(Mandatory = $false)]
        [int]$Top

    )

    Write-Verbose 'Retrieving ListGDAPRelationships from the CIPP API'

    $endpoint = '/api/ListGDAPRelationships'
    $params = @{
        id                         = $ID
    }

    if ($PSBoundParameters.ContainsKey('Filter')) { $params['$filter'] = $Filter }
    if ($PSBoundParameters.ContainsKey('Top')) { $params['$top'] = $Top }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
