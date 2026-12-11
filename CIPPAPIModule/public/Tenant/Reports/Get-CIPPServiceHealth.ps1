<#
.SYNOPSIS
Gets service health information.

.DESCRIPTION
The Get-CIPPServiceHealth function retrieves active service health issues from CIPP.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant where the operation will be performed. Use 'AllTenants' to get health information for all tenants, or use the AllTenants switch parameter.

.PARAMETER AllTenants
When specified, retrieves service health information for all tenants.

.PARAMETER DisplayName
When querying a specific tenant, the tenant name to show in the TenantName column of the results. Optional, the column is empty without it. Ignored for 'AllTenants'.

.PARAMETER DefaultDomainName
When querying a specific tenant, the domain to show in the DefaultDomainName column of the results. Optional, the column is empty without it. Ignored for 'AllTenants'.

.EXAMPLE
Get-CIPPServiceHealth -CustomerTenantID "AllTenants"
Returns active service health issues for all tenants.

.EXAMPLE
Get-CIPPServiceHealth -CustomerTenantID "contoso.onmicrosoft.com"
Returns active service health issues for the specified tenant.

.EXAMPLE
Get-CIPPServiceHealth -CustomerTenantID "12345678-1234-1234-1234-1234567890AB" -DisplayName "Contoso" -DefaultDomainName "contoso.onmicrosoft.com"
Returns active service health issues for the specified tenant, labelled with its name and domain.

.NOTES
Requires Tenant.Administration.Read permissions.
Only returns active issues (where endDateTime is null).
#>

function Get-CIPPServiceHealth {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$AllTenants,

        [Parameter(Mandatory = $false)]
        [string]$DisplayName,

        [Parameter(Mandatory = $false)]
        [string]$DefaultDomainName
    )

    if ($AllTenants.IsPresent -eq $true) {
        $CustomerTenantID = 'AllTenants'
    }

    Write-Verbose "Getting service health information for tenant $CustomerTenantID"

    $endpoint = '/api/ListServiceHealth'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('DisplayName')) { $params.displayName = $DisplayName }
    if ($PSBoundParameters.ContainsKey('DefaultDomainName')) { $params.defaultDomainName = $DefaultDomainName }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET
}