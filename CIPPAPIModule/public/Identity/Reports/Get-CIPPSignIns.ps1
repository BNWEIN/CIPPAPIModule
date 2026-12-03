<#
.SYNOPSIS
Retrieves sign-in information for a specific customer tenant.

.DESCRIPTION
The Get-CIPPSignIns function retrieves sign-in information for a specific customer tenant. It can filter the results based on various criteria such as failed logons.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant for which to retrieve sign-in information. This parameter is mandatory.

.PARAMETER failedlogononly
Indicates whether to retrieve only failed logon sign-ins (error code 50126). This parameter is optional. Ignored when -Filter is given.

.PARAMETER filter
Specifies an OData filter for the sign-in results. This parameter is optional. When given it replaces the default filter, so -Days and -FailedLogonOnly are ignored.

.PARAMETER Days
Number of days of sign-ins to retrieve. This parameter is optional, defaults to 7 server-side. Ignored when -Filter is given.

.PARAMETER FailureThreshold
Only return users with at least this many failed sign-ins. This parameter is optional and only applies together with -FailedLogonOnly.

.EXAMPLE
Get-CIPPSignIns -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -failedlogononly

This example retrieves all failed logon sign-ins for the customer tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPSignIns -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -FailedLogonOnly -Days 3 -FailureThreshold 5

This example retrieves the failed logon sign-ins of the last 3 days for users with at least 5 failures.

#>

function Get-CIPPSignIns {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [switch]$FailedLogonOnly,
        [Parameter(Mandatory = $false)]
        [string]$Filter,
        [Parameter(Mandatory = $false)]
        [int]$Days,
        [Parameter(Mandatory = $false)]
        [int]$FailureThreshold
    )

    Write-Verbose "Getting Signins for $CustomerTenantID"
    $endpoint = '/api/listsignins'
    $params = @{
        tenantFilter = $CustomerTenantID
        filter       = $Filter
    }

    if ($FailedLogonOnly) {
        $params.failedLogonsOnly = 'true'
    }
    if ($PSBoundParameters.ContainsKey('Days')) { $params.Days = $Days }
    if ($PSBoundParameters.ContainsKey('FailureThreshold')) { $params.FailureThreshold = $FailureThreshold }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
