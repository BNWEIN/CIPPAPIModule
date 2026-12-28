<#
.SYNOPSIS
    Retrieves container logs for the CIPP backend process.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListContainerLogs. Only the parameters you pass are sent,
    so the backend defaults apply to the rest.

.PARAMETER File
    The File value sent to the CIPP API.

.PARAMETER Action
    What to do: ReadLog (default server-side), SearchAll, Query, ListFiles or GetInfo.

.PARAMETER Tail
    Number of lines to return for ReadLog and SearchAll. Defaults to 500 server-side, 0 returns all lines.

.PARAMETER From
    The From value sent to the CIPP API.

.PARAMETER Query
    The log query to run, such as 'where Level == "ERR" | take 100'. Only used with -Action Query.

.PARAMETER Regex
    The Regex value sent to the CIPP API.

.PARAMETER Search
    The Search value sent to the CIPP API.

.PARAMETER Level
    The Level value sent to the CIPP API.

.PARAMETER Exclude
    The Exclude value sent to the CIPP API.

.PARAMETER SortDesc
    The SortDesc value sent to the CIPP API.

.PARAMETER To
    The To value sent to the CIPP API.

.EXAMPLE
    Get-CIPPContainerLogs

.EXAMPLE
    Get-CIPPContainerLogs -Action 'SearchAll' -Search 'timeout' -Level 'ERR' -Tail 100
#>
function Get-CIPPContainerLogs {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$File,

        [Parameter(Mandatory = $false)]
        [string]$Action,

        [Parameter(Mandatory = $false)]
        [int]$Tail,

        [Parameter(Mandatory = $false)]
        [string]$From,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Regex,

        [Parameter(Mandatory = $false)]
        [string]$Search,

        [Parameter(Mandatory = $false)]
        [string]$Level,

        [Parameter(Mandatory = $false)]
        [string]$Exclude,

        [Parameter(Mandatory = $false)]
        [switch]$SortDesc,

        [Parameter(Mandatory = $false)]
        [string]$To

    )

    Write-Verbose 'Retrieving ListContainerLogs from the CIPP API'

    $endpoint = '/api/ListContainerLogs'
    # Only bound values are sent: an empty or 0 value would override the backend defaults
    $params = @{}
    foreach ($Key in 'File', 'Action', 'Tail', 'From', 'Query', 'Regex', 'Search', 'Level', 'Exclude', 'SortDesc', 'To') {
        if ($PSBoundParameters.ContainsKey($Key)) { $params[$Key] = $PSBoundParameters[$Key] }
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
