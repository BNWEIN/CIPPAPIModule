<#
.SYNOPSIS
    Resets or removes the passcode on an Intune managed device.
.DESCRIPTION
    Runs a passcode action on an Intune managed device via the CIPP API endpoint ExecDevicePasscodeAction.
    resetPasscode returns the new passcode when Intune generates one immediately, otherwise it is queued.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER DeviceID
    The Intune managed device id.
.PARAMETER Action
    resetPasscode or removeDevicePasscode.
.EXAMPLE
    Invoke-CIPPDevicePasscodeAction -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '98765432-4321-4321-4321-0987654321ba' -Action 'resetPasscode'
#>
function Invoke-CIPPDevicePasscodeAction {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$DeviceID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('resetPasscode', 'removeDevicePasscode', IgnoreCase = $false)]
        [string]$Action
    )

    Write-Verbose "Running $Action on device $DeviceID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecDevicePasscodeAction'
    $body = @{
        tenantFilter = $CustomerTenantID
        GUID         = $DeviceID
        Action       = $Action
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
