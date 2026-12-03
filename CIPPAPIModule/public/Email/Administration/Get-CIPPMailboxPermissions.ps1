<#
.SYNOPSIS
Retrieves mailbox permissions for a specified customer tenant and user ID.

.DESCRIPTION
The Get-CIPPMailboxPermissions function retrieves mailbox permissions for a specified customer tenant and user ID. It makes an API call to the "/api/listmailboxpermissions" endpoint with the provided parameters.

.PARAMETER CustomerTenantID
The ID of the customer tenant for which mailbox permissions are to be retrieved. This parameter is mandatory.

.PARAMETER UserID
The ID of the user whose mailbox permissions are read live from Exchange Online. Required unless -UseReportDB is used; cannot be combined with it (the cached report only covers all mailboxes).

.PARAMETER UseReportDB
Retrieves mailbox permissions for all mailboxes from the CIPP report database cache instead of live Exchange Online data. Required unless -UserID is used. Use 'AllTenants' with this switch for cached cross-tenant data.

.PARAMETER ByUser
Only with -UseReportDB. Pivots the cached report by user (which mailboxes each user can access) instead of by mailbox.

.PARAMETER User
Only with -UseReportDB and -ByUser. Returns only the entry for this user.

.EXAMPLE
Get-CIPPMailboxPermissions -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "user1@domain.com"

This example retrieves mailbox permissions for the customer tenant with ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" and the user with ID "user1@domain.com".

.EXAMPLE
Get-CIPPMailboxPermissions -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB

This example retrieves the cached mailbox permissions report for all mailboxes in the "contoso.onmicrosoft.com" tenant from the report database.

.EXAMPLE
Get-CIPPMailboxPermissions -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB -ByUser -User "user1@contoso.com"

This example retrieves the mailboxes that "user1@contoso.com" has permissions on, from the cached report.

#>

function Get-CIPPMailboxPermissions {
    [CmdletBinding(DefaultParameterSetName = 'User')]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true, ParameterSetName = 'User')]
        [string]$UserID,
        [Parameter(Mandatory = $true, ParameterSetName = 'Report')]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false, ParameterSetName = 'Report')]
        [switch]$ByUser,
        [Parameter(Mandatory = $false, ParameterSetName = 'Report')]
        [string]$User
    )

    if ($PSCmdlet.ParameterSetName -eq 'Report' -and -not $UseReportDB) {
        throw 'Parameter combination is not valid. Provide -UserID or -UseReportDB.'
    }
    if ($User -and -not $ByUser) {
        throw 'Parameter combination is not valid. -User filters the user-grouped report and needs -ByUser.'
    }

    Write-Verbose "Getting mailbox permissions for $CustomerTenantID"
    $endpoint = '/api/listmailboxpermissions'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSCmdlet.ParameterSetName -eq 'User') { $params['userid'] = $UserID }
    if ($UseReportDB.IsPresent) { $params['UseReportDB'] = $true }
    if ($ByUser.IsPresent) { $params['ByUser'] = 'true' }
    if ($PSBoundParameters.ContainsKey('User')) { $params['User'] = $User }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
