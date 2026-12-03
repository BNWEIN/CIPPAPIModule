<#
.SYNOPSIS
Retrieves calendar permissions for a user in a specified customer tenant.

.DESCRIPTION
The Get-CIPPCalendarPerms function retrieves the calendar permissions for a user in a specified customer tenant using the CIPP API. It sends a request to the "/api/listcalendarpermissions" endpoint with the provided customer tenant ID and user ID.

.PARAMETER CustomerTenantID
The ID of the customer tenant.

.PARAMETER UserID
The ID of the user whose calendar permissions are read live from Exchange Online. Required unless -UseReportDB is used; cannot be combined with it (the cached report only covers all mailboxes).

.PARAMETER UseReportDB
Retrieves calendar permissions for all mailboxes from the CIPP report database cache instead of live Exchange Online data. Required unless -UserID is used. Use 'AllTenants' with this switch for cached cross-tenant data.

.PARAMETER ByUser
Only with -UseReportDB. Pivots the cached report by user (what each user can access) instead of by calendar.

.EXAMPLE
Get-CIPPCalendarPerms -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "john.doe@example.com"
Retrieves the calendar permissions for the user "john.doe@example.com" in the customer tenant with ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPCalendarPerms -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
Retrieves the cached calendar permissions report for all mailboxes in the "contoso.onmicrosoft.com" tenant from the report database.

.EXAMPLE
Get-CIPPCalendarPerms -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB -ByUser
Retrieves the cached calendar permissions report for the "contoso.onmicrosoft.com" tenant, grouped by the user holding the permissions.

#>

function Get-CIPPCalendarPerms {
    [CmdletBinding(DefaultParameterSetName = 'User')]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true, ParameterSetName = 'User')]
        [string]$UserID,
        [Parameter(Mandatory = $true, ParameterSetName = 'Report')]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false, ParameterSetName = 'Report')]
        [switch]$ByUser
    )

    Write-Verbose "Getting user calendar permissions for user: $UserID"
    $Endpoint = '/api/listcalendarpermissions'
    $Params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSCmdlet.ParameterSetName -eq 'Report' -and -not $UseReportDB) { throw 'Parameter combination is not valid. Provide -UserID or -UseReportDB.' }
    if ($PSCmdlet.ParameterSetName -eq 'User') { $Params['userId'] = $UserID }
    if ($UseReportDB.IsPresent) { $Params['UseReportDB'] = $true }
    if ($ByUser.IsPresent) { $Params['ByUser'] = 'true' }
    Invoke-CIPPRestMethod -Endpoint $Endpoint -Params $Params
}
