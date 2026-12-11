<#
.SYNOPSIS
Retrieves app consent requests for a specific customer tenant.

.DESCRIPTION
The Get-CIPPAppConsentReqs function retrieves app consent requests for a specific customer tenant by making a REST API call to the "/api/listappconsentrequests" endpoint.

.PARAMETER CustomerTenantID
The ID of the customer tenant for which to retrieve app consent requests. This parameter is mandatory.

.PARAMETER RequestStatus
Only return requests with this status: InProgress (pending), Expired or Completed. Returns all requests when omitted.

.EXAMPLE
Get-CIPPAppConsentReqs -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
Retrieves app consent requests for the customer tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPAppConsentReqs -CustomerTenantID "contoso.onmicrosoft.com" -RequestStatus InProgress
Retrieves only the pending app consent requests for the customer tenant "contoso.onmicrosoft.com".

#>
function Get-CIPPAppConsentReqs {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [ValidateSet('InProgress', 'Expired', 'Completed')]
        [string]$RequestStatus
    )
    
    Write-Verbose "Getting app consent requests for customer: $CustomerTenantID"
    $Endpoint = '/api/listappconsentrequests'
    $Params = @{
        tenantFilter = $CustomerTenantID
    }
    # The backend only filters when Filter is true and RequestStatus is set
    if ($PSBoundParameters.ContainsKey('RequestStatus')) {
        $Params['Filter'] = 'true'
        $Params['RequestStatus'] = $RequestStatus
    }
    
    Invoke-CIPPRestMethod -Endpoint $Endpoint -Params $Params

}