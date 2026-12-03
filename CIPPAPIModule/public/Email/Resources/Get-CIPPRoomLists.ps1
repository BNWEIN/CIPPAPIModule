<#
.SYNOPSIS
Retrieves room lists for a specific customer tenant.

.DESCRIPTION
The Get-CIPPRoomLists function retrieves room lists for a specific customer tenant by making a REST API call to the "/api/listroomlists" endpoint.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant.

.PARAMETER GroupID
Returns the details of one room list (identity, GUID or address) instead of the list of all room lists.

.PARAMETER Members
Only with -GroupID. Includes the room list's members.

.PARAMETER Owners
Only with -GroupID. Includes the room list's owners.

.EXAMPLE
Get-CIPPRoomLists -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
Retrieves room lists for the customer tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPRoomLists -CustomerTenantID "contoso.onmicrosoft.com" -GroupID "rooms@contoso.com" -Members -Owners
Retrieves the room list "rooms@contoso.com" with its members and owners.

#>
function Get-CIPPRoomLists {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$GroupID,
        [Parameter(Mandatory = $false)]
        [switch]$Members,
        [Parameter(Mandatory = $false)]
        [switch]$Owners
    )

    if (-not $GroupID -and ($Members.IsPresent -or $Owners.IsPresent)) {
        throw 'Parameter combination is not valid. Please provide a GroupID when using Members or Owners.'
    }
    Write-Verbose "Retrieving room lists for tenant $CustomerTenantID"
    $Endpoint = '/api/ListRoomLists'
    $Params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('GroupID')) { $Params['groupID'] = $GroupID }
    if ($Members.IsPresent) { $Params['members'] = 'true' }
    if ($Owners.IsPresent) { $Params['owners'] = 'true' }

    Invoke-CIPPRestMethod -Endpoint $Endpoint -Params $Params

}