<#
.SYNOPSIS
Gets tenant groups from the CIPP API.

.DESCRIPTION
The Get-CIPPTenantGroups function retrieves a list of tenant groups from the CIPP API. It can optionally filter by a specific group ID.

.PARAMETER GroupID
Optional. The ID of the group to filter by.

.PARAMETER IncludeUsage
Optional. Adds a Usage list to each group: the standards templates, scheduled tasks, alert rules, custom roles, data mappings and dynamic group rules that reference it.

.EXAMPLE
Get-CIPPTenantGroups
Returns all tenant groups.

.EXAMPLE
Get-CIPPTenantGroups -IncludeUsage
Returns all tenant groups with where each one is used.

.EXAMPLE
Get-CIPPTenantGroups -GroupID "12345678-1234-1234-1234-1234567890AB"
Returns the tenant group with the specified ID.

#>
function Get-CIPPTenantGroups {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$GroupID,
        [Parameter(Mandatory = $false)]
        [switch]$IncludeUsage
    )

    Write-Verbose 'Retrieving tenant groups'
    $endpoint = '/api/ListTenantGroups'
    $params = @{}

    if ($GroupID) {
        Write-Verbose "Filtering by group ID: $GroupID"
        $params['groupId'] = $GroupID
    }
    if ($IncludeUsage.IsPresent) { $params['includeUsage'] = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
