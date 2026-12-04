<#
.SYNOPSIS
    Enables or disables a CIPP alert rule.
.DESCRIPTION
    Enables or disables an alert rule without deleting it via the CIPP API endpoint /api/ExecToggleAlert.
    Works for both audit log alerts and scheduled alert tasks.
.PARAMETER ID
    The alert's RowKey (see Get-CIPPAlertsQueue).
.PARAMETER EventType
    The alert's EventType: 'Audit log Alert' or 'Scheduled Task'. Defaults to Scheduled Task server-side,
    so an audit log alert needs it.
.PARAMETER Disabled
    $true disables the alert, $false enables it.
.EXAMPLE
    Set-CIPPAlertState -ID '0b2a6b1c-1234-4321-abcd-1234567890ab' -EventType 'Audit log Alert' -Disabled $true
#>
function Set-CIPPAlertState {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$ID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Audit log Alert', 'Scheduled Task')]
        [string]$EventType,

        [Parameter(Mandatory = $true)]
        [bool]$Disabled
    )

    Write-Verbose "Setting alert $ID disabled=$Disabled"

    $endpoint = '/api/ExecToggleAlert'
    $body = @{
        ID       = $ID
        Disabled = $Disabled
    }
    if ($EventType) { $body.EventType = $EventType }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
