<#
.SYNOPSIS
Retrieves the alerts from the queue.

.DESCRIPTION
The Get-CIPPAlertsQueue function retrieves the configured alert rules (audit log webhook rules and scheduled alert tasks) through the CIPP API endpoint /api/ListAlertsQueue. It takes no tenant: the results cover every tenant the caller is allowed to see.

.EXAMPLE
Get-CIPPAlertsQueue
Retrieves the alerts from the queue.

.NOTES
Requires appropriate permissions to access queue information.
#>

function Get-CIPPAlertsQueue {
    [CmdletBinding()]
    Param()

    Write-Verbose 'Getting Alerts Queue'
    $endpoint = '/api/ListAlertsQueue'
    $params = @{
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}