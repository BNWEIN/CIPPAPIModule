<#
.SYNOPSIS
    Lists the Defender isolation and antivirus scan history of one device.
.DESCRIPTION
    Reads up to 50 isolate, release and antivirus scan actions for one Microsoft Defender for Endpoint device live
    from Defender, newest first, via the CIPP API endpoint /api/ListDefenderMachineActions.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID). AllTenants is not accepted.
.PARAMETER MachineId
    The device's Defender id (40 hexadecimal characters), as listed by Get-CIPPDefenderMachines.
.EXAMPLE
    Get-CIPPDefenderMachineActions -CustomerTenantID 'contoso.onmicrosoft.com' -MachineId '1e5bc9d7e413ddd7902c2932e418702b84d0cc07'
#>
function Get-CIPPDefenderMachineActions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('^[0-9a-fA-F]{40}$')]
        [string]$MachineId
    )

    Write-Verbose "Getting Defender actions for machine $MachineId in tenant $CustomerTenantID"

    $endpoint = '/api/ListDefenderMachineActions'
    $params = @{
        tenantFilter = $CustomerTenantID
        machineId    = $MachineId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
