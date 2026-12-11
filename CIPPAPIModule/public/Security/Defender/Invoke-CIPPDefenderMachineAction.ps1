<#
.SYNOPSIS
    Isolates, releases or antivirus scans a Defender device.
.DESCRIPTION
    Sends one Microsoft Defender for Endpoint response action to one device via the CIPP API endpoint ExecDefenderMachineAction.
    Returns Defender's action id and status. While another action of the same kind is in progress on the device,
    Defender refuses the new one; check Get-CIPPDefenderMachineActions before sending it again.
.PARAMETER CustomerTenantID
    One tenant: its default domain or tenant id.
.PARAMETER MachineID
    The device's Defender id (40 hexadecimal characters), as listed by Get-CIPPDefenderMachines.
.PARAMETER Action
    Isolate, Release or Scan.
.PARAMETER IsolationType
    Isolate only. Full (default server-side) cuts the device off the network except for Defender; Selective allows the limited connections Defender permits during selective isolation.
.PARAMETER ScanType
    Scan only. Quick (default server-side) or Full.
.PARAMETER Comment
    Optional note, added to the action in Defender after the technician's name.
.EXAMPLE
    Invoke-CIPPDefenderMachineAction -CustomerTenantID 'contoso.onmicrosoft.com' -MachineID '1e5bc9d7e413ddd7902c2932e418702b84d0cc07' -Action 'Isolate' -IsolationType 'Selective' -Comment 'Suspected compromise'
.EXAMPLE
    Invoke-CIPPDefenderMachineAction -CustomerTenantID 'contoso.onmicrosoft.com' -MachineID '1e5bc9d7e413ddd7902c2932e418702b84d0cc07' -Action 'Scan' -ScanType 'Full'
#>
function Invoke-CIPPDefenderMachineAction {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('\A[0-9a-fA-F]{40}\z')]
        [string]$MachineID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Isolate', 'Release', 'Scan', IgnoreCase = $false)]
        [string]$Action,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Full', 'Selective', IgnoreCase = $false)]
        [string]$IsolationType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Quick', 'Full', IgnoreCase = $false)]
        [string]$ScanType,

        [Parameter(Mandatory = $false)]
        [string]$Comment
    )

    if ($IsolationType -and $Action -cne 'Isolate') { throw 'IsolationType applies only to the Isolate action.' }
    if ($ScanType -and $Action -cne 'Scan') { throw 'ScanType applies only to the Scan action.' }

    Write-Verbose "Sending Defender $Action to machine $MachineID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecDefenderMachineAction'
    $body = @{
        tenantFilter = $CustomerTenantID
        machineId    = $MachineID
        Action       = $Action
    }
    if ($IsolationType) { $body.IsolationType = $IsolationType }
    if ($ScanType) { $body.ScanType = $ScanType }
    if ($Comment) { $body.Comment = $Comment }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
