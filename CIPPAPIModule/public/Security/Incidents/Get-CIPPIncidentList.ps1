<#
.SYNOPSIS
Retrieves a list of incidents for a specific customer.

.DESCRIPTION
The Get-CIPPIncidentList function retrieves a list of incidents for a specific customer identified by their tenant ID.

.PARAMETER CustomerTenantID
The tenant ID of the customer for whom to retrieve the incidents.

.PARAMETER StartDate
Only return incidents created on or after this date. Optional, sent to the API as YYYYMMDD.

.PARAMETER EndDate
Only return incidents created on or before this date. Optional, sent to the API as YYYYMMDD.

.EXAMPLE
Get-CIPPIncidentList -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
Retrieves the incidents for the customer with the tenant ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPIncidentList -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -StartDate (Get-Date).AddDays(-30) -EndDate (Get-Date)
Retrieves the incidents created in the last 30 days.

#>
function Get-CIPPIncidentList {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [datetime]$StartDate,
        [Parameter(Mandatory = $false)]
        [datetime]$EndDate
    )
    
    Write-Verbose "Getting Incidents for customer: $CustomerTenantID"
    $endpoint = '/api/execincidentslist'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('StartDate')) { $params.StartDate = $StartDate.ToString('yyyyMMdd') }
    if ($PSBoundParameters.ContainsKey('EndDate')) { $params.EndDate = $EndDate.ToString('yyyyMMdd') }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
