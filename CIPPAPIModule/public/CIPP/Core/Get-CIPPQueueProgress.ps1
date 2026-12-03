<#
.SYNOPSIS
    Reports the combined progress of several CIPP background queues.
.DESCRIPTION
    Calls /api/ListCippQueues. Returns Queues (each queue as Get-CIPPQueue reports it, plus its
    QueueId), MissingQueueIds (ids that were not found) and a Summary rolled up across the set
    (task counts, PercentComplete, IsComplete and the least complete Status).
.PARAMETER QueueIds
    The queue ids to report on.
.EXAMPLE
    Get-CIPPQueueProgress -QueueIds '1b2c3d4e-...', '5f6a7b8c-...'
#>
function Get-CIPPQueueProgress {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string[]]$QueueIds
    )

    Write-Verbose "Getting progress of $($QueueIds.Count) queue(s)"

    $endpoint = '/api/ListCippQueues'
    $params = @{
        QueueIds = $QueueIds -join ','
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
