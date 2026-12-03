<#
.SYNOPSIS
Retrieves licenses for a specific customer tenant.

.DESCRIPTION
The Get-CIPPLicenses function retrieves licenses for a specific customer tenant by making a REST API call to the "/api/ListLicenses" endpoint.

.PARAMETER CustomerTenantID
The ID of the customer tenant for which licenses need to be retrieved.

.EXAMPLE
Get-CIPPLicenses -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
Retrieves licenses for the customer tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.PARAMETER IncludeExcluded
Also returns the license SKUs excluded in the CIPP license settings (except those also hidden from the license picker).

.EXAMPLE
Get-CIPPLicenses -CustomerTenantID "contoso.onmicrosoft.com"
Retrieves licenses for the customer tenant with the ID "contoso.onmicrosoft.com".

.EXAMPLE
Get-CIPPLicenses -CustomerTenantID "contoso.onmicrosoft.com" -IncludeExcluded
Retrieves licenses for the customer tenant, including excluded license SKUs.

#>
function Get-CIPPLicenses {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeExcluded
    )

    Write-Verbose "Getting Licenses for $CustomerTenantID"
    $endpoint = '/api/ListLicenses'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($IncludeExcluded.IsPresent) { $params.IncludeExcluded = 'true' }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}