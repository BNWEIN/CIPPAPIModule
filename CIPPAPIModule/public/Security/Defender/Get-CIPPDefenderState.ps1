<#
.SYNOPSIS
Retrieves the Defender state for a specific customer.

.DESCRIPTION
The Get-CIPPDefenderState function retrieves the Defender state for a specific customer identified by their tenant ID.

.PARAMETER CustomerTenantID
Specifies the tenant (domain or GUID) of the customer for whom the Defender state needs to be retrieved.

.PARAMETER DeviceID
The Intune managed device ID to retrieve the Defender state for. Optional, all managed devices are returned when omitted.

.EXAMPLE
Get-CIPPDefenderState -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
Retrieves the Defender state for the customer with the specified tenant ID.

.EXAMPLE
Get-CIPPDefenderState -CustomerTenantID "contoso.onmicrosoft.com" -DeviceID "0b7c2a3e-1d4f-4e5a-9b6c-7d8e9f0a1b2c"
Retrieves the Defender state for a single managed device.

#>
function Get-CIPPDefenderState {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [guid]$DeviceID
    )
    
    Write-Verbose "Getting Defender State for customer: $CustomerTenantID"
    $endpoint = '/api/listdefenderstate'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('DeviceID')) { $params.DeviceID = $DeviceID }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params

}