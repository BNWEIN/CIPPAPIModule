<#
.SYNOPSIS
Retrieves and compares applied standards across tenants.

.DESCRIPTION
The Get-CIPPStandardsCompare function retrieves the current state of applied standards across all managed tenants 
or a specific tenant. This allows you to compare which standards are applied and their configurations.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant to filter results. This parameter is optional. 
If not provided, standards for all tenants will be retrieved.

.PARAMETER TemplateId
Specifies the GUID of a standards template to limit the results to the standards that template covers. This parameter is optional.

.EXAMPLE
Get-CIPPStandardsCompare
Retrieves applied standards for all managed tenants.

.EXAMPLE
Get-CIPPStandardsCompare -CustomerTenantID "contoso.onmicrosoft.com"
Retrieves applied standards for a specific tenant.

.EXAMPLE
Get-CIPPStandardsCompare -CustomerTenantID "contoso.onmicrosoft.com" -TemplateId "00000000-0000-0000-0000-000000000000"
Retrieves the tenant's applied standards that belong to one standards template.

.NOTES
This function retrieves standards reports from the CippStandardsReports table.
Each standard's value and last refresh time are included in the results.
#>

function Get-CIPPStandardsCompare {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$TemplateId
    )

    Write-Verbose "Retrieving standards comparison"
    
    $endpoint = '/api/ListStandardsCompare'
    $params = @{}
    
    if ($CustomerTenantID) {
        $params.tenantFilter = $CustomerTenantID
        Write-Verbose "Filtering by tenant: $CustomerTenantID"
    }
    if ($PSBoundParameters.ContainsKey('TemplateId')) { $params.templateId = $TemplateId }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
