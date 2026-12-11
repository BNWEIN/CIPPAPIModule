<#
.SYNOPSIS
Gets scheduled tasks from CIPP.

.DESCRIPTION
The Get-CIPPScheduledTask function retrieves scheduled tasks from CIPP with optional filtering capabilities.

.PARAMETER ShowHidden
Optional. If specified, includes hidden tasks in the results.

.PARAMETER Name
Optional. Filter tasks by name.

.PARAMETER Type
Optional. Filter tasks by command type.

.PARAMETER Id
Optional. Returns only the task with this ID. The other filters except CustomerTenantID are ignored.

.PARAMETER CustomerTenantID
Optional. Returns only tasks for this tenant (customer ID, default domain or initial domain).

.PARAMETER SearchTitle
Optional. Filter tasks by name with wildcards (e.g. '*Vacation*').

.PARAMETER Reference
Optional. Returns only tasks whose reference contains this text, case-insensitive (e.g. '[ID:1528]').

.PARAMETER TaskState
Optional. Returns only tasks in these states (e.g. 'Planned', 'Running', 'Completed').

.EXAMPLE
Get-CIPPScheduledTask -Id '11111111-2222-3333-4444-555555555555'
Returns a single scheduled task.

.EXAMPLE
Get-CIPPScheduledTask -CustomerTenantID 'contoso.onmicrosoft.com' -TaskState 'Planned', 'Running' -SearchTitle '*Vacation*' -Reference '[ID:1528]'
Returns the planned or running tasks for a tenant whose name matches '*Vacation*' and whose reference contains '[ID:1528]'.

.EXAMPLE
Get-CIPPScheduledTask
Returns all visible scheduled tasks.

.EXAMPLE
Get-CIPPScheduledTask -ShowHidden
Returns all scheduled tasks, including hidden ones.

.EXAMPLE
Get-CIPPScheduledTask -Name "Daily Backup" -Type "Backup"
Returns tasks matching the specified name and type.

.NOTES
Requires CIPP.Scheduler.Read permissions.
Tasks are filtered based on the user's tenant access permissions.
#>

function Get-CIPPScheduledTask {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$ShowHidden,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$SearchTitle,

        [Parameter(Mandatory = $false)]
        [string]$Reference,

        [Parameter(Mandatory = $false)]
        [string[]]$TaskState
    )

    Write-Verbose 'Getting scheduled tasks'

    $endpoint = '/api/ListScheduledItems'
    $params = @{}

    if ($ShowHidden) { 
        Write-Verbose 'Including hidden tasks'
        $params['ShowHidden'] = $true 
    }
    if ($Name) { 
        Write-Verbose "Filtering by name: $Name"
        $params['Name'] = $Name 
    }
    if ($Type) { 
        Write-Verbose "Filtering by type: $Type"
        $params['Type'] = $Type
    }
    if ($PSBoundParameters.ContainsKey('Id')) { $params['Id'] = $Id }
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $params['tenantFilter'] = $CustomerTenantID }
    if ($PSBoundParameters.ContainsKey('SearchTitle')) { $params['SearchTitle'] = $SearchTitle }
    if ($PSBoundParameters.ContainsKey('Reference')) { $params['Reference'] = $Reference }
    if ($PSBoundParameters.ContainsKey('TaskState')) { $params['TaskState'] = $TaskState -join ',' }

    $tasks = Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET

    foreach ($task in $tasks) {
        # Ensure Parameters property exists
        if (-not $task.Parameters) {
            $task | Add-Member -NotePropertyName Parameters -NotePropertyValue @{} -Force
        }
        # Convert Parameters from string to object if needed
        elseif ($task.Parameters -is [string]) {
            try {
                $task.Parameters = $task.Parameters | ConvertFrom-Json -ErrorAction Stop
            } catch {
                Write-Verbose "Failed to parse Parameters JSON for task: $($task.Name)"
                $task.Parameters = @{}
            }
        }
    }

    $tasks
}