<#
.SYNOPSIS
    Lists service principals in a customer tenant owned by the partner or specified vendor tenant IDs, useful for identif.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListGDAPServicePrincipals.

.PARAMETER VendorTenantIds
    Comma-separated vendor tenant IDs (GUIDs) whose apps to list. Only used with -OwnerType vendor.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER OwnerType
    Whose apps to list: 'partner' (apps owned by the configured partner tenants) or 'vendor' (apps owned by -VendorTenantIds). Defaults to 'partner' server-side.

.PARAMETER Top
    Page size of the Graph request (sent as $top). Defaults to 999 server-side. CIPP follows the paging, so it does not limit the number of service principals returned.

.EXAMPLE
    Get-CIPPGDAPServicePrincipals -CustomerTenantID 'contoso.onmicrosoft.com'

.EXAMPLE
    Get-CIPPGDAPServicePrincipals -CustomerTenantID 'contoso.onmicrosoft.com' -OwnerType vendor -VendorTenantIds '<VendorTenantId1>,<VendorTenantId2>' -Top 100
#>
function Get-CIPPGDAPServicePrincipals {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$VendorTenantIds,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('partner', 'vendor')]
        [string]$OwnerType,

        [Parameter(Mandatory = $false)]
        [int]$Top

    )

    Write-Verbose 'Retrieving ListGDAPServicePrincipals from the CIPP API'

    $endpoint = '/api/ListGDAPServicePrincipals'
    $params = @{
        tenantFilter               = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('VendorTenantIds')) { $params['vendorTenantIds'] = $VendorTenantIds }
    if ($PSBoundParameters.ContainsKey('OwnerType')) { $params['ownerType'] = $OwnerType }
    if ($PSBoundParameters.ContainsKey('Top')) { $params['$top'] = $Top }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
