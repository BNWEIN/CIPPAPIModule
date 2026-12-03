<#
.SYNOPSIS
    ListObjectHistory.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListObjectHistory.

.PARAMETER ObjectID
    The object ID (GUID) of the tenant object to return the change history for.

.PARAMETER ObjectType
    Optional. The type of the object, e.g. 'conditionalAccessPolicy', or an Exchange type ('mailbox', 'sharedMailbox', 'distributionList', 'mailContact') to query the Exchange audit log only. When omitted the type is resolved from the directory.

.PARAMETER CustomerTenantID
    The customer tenant domain or GUID to query.

.PARAMETER Days
    Optional. Number of days of history to return, 1 to 90. Defaults to 30 server-side.

.EXAMPLE
    Get-CIPPObjectHistory -ObjectID '<ObjectID>' -CustomerTenantID '<CustomerTenantID>'

.EXAMPLE
    Get-CIPPObjectHistory -ObjectID '<ObjectID>' -ObjectType 'conditionalAccessPolicy' -CustomerTenantID '<CustomerTenantID>' -Days 7
#>
function Get-CIPPObjectHistory {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [guid]$ObjectID,

        [Parameter(Mandatory = $false)]
        [string]$ObjectType,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [int]$Days

    )

    Write-Verbose 'Retrieving ListObjectHistory from the CIPP API'

    $endpoint = '/api/ListObjectHistory'
    $params = @{}
    $params['objectId'] = $ObjectID
    if ($PSBoundParameters.ContainsKey('ObjectType')) { $params['objectType'] = $ObjectType }
    $params['tenantFilter'] = $CustomerTenantID
    if ($PSBoundParameters.ContainsKey('Days')) { $params['days'] = $Days }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
