<#
.SYNOPSIS
    Retrieves health status and diagnostics for CIPP background worker processes.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListWorkerHealth. Only the parameters you pass are sent,
    so the backend defaults apply to the rest.

.PARAMETER Priority
    The new priority for the ChangePriority action.

.PARAMETER Action
    What to return: Snapshot (default server-side), Summary, Pool, History, Startup, Jobs, Runs, CacheDiag
    or MemoryDetail. CancelJob, CancelRun, DeleteJob and ChangePriority change worker state.

.PARAMETER Minutes
    History range in minutes for the History action. Defaults to 60 server-side.

.PARAMETER PoolType
    Worker pool for the Pool action. Defaults to http server-side.

.PARAMETER Limit
    Maximum number of jobs for the Jobs action. Defaults to 100 server-side.

.PARAMETER JobID
    The job for the CancelJob, DeleteJob and ChangePriority actions.

.PARAMETER MaxPoints
    Maximum number of data points for the History action.

.PARAMETER RunName
    Filters the Jobs action to one run, or names the run for the CancelRun action.

.PARAMETER Status
    Filters the Jobs action by job status.

.EXAMPLE
    Get-CIPPWorkerHealth

.EXAMPLE
    Get-CIPPWorkerHealth -Action 'History' -Minutes 30 -MaxPoints 50

.EXAMPLE
    Get-CIPPWorkerHealth -Action 'Jobs' -Limit 10
#>
function Get-CIPPWorkerHealth {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Priority,

        [Parameter(Mandatory = $false)]
        [string]$Action,

        [Parameter(Mandatory = $false)]
        [int]$Minutes,

        [Parameter(Mandatory = $false)]
        [string]$PoolType,

        [Parameter(Mandatory = $false)]
        [int]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$JobID,

        [Parameter(Mandatory = $false)]
        [int]$MaxPoints,

        [Parameter(Mandatory = $false)]
        [string]$RunName,

        [Parameter(Mandatory = $false)]
        [string]$Status

    )

    Write-Verbose 'Retrieving ListWorkerHealth from the CIPP API'

    $endpoint = '/api/ListWorkerHealth'
    # Only bound values are sent: an empty or 0 value would override the backend defaults
    $params = @{}
    foreach ($Key in 'Priority', 'Action', 'Minutes', 'PoolType', 'Limit', 'JobID', 'MaxPoints', 'RunName', 'Status') {
        if ($PSBoundParameters.ContainsKey($Key)) { $params[$Key] = $PSBoundParameters[$Key] }
    }

    $method = $Action -in 'CancelJob', 'CancelRun', 'DeleteJob', 'ChangePriority' ? 'POST' : 'GET'
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method $method
}
