<#
.SYNOPSIS
Retrieves shared mailboxes with account enabled for a specific customer tenant ID.

.DESCRIPTION
The Get-CIPPEnabledSharedMailboxes function retrieves shared mailboxes with account enabled for a specific customer tenant ID. It makes use of the Invoke-CIPPRestMethod function to send a request to the CIPP API and retrieve the shared mailboxes.

.PARAMETER CustomerTenantID
Specifies the customer tenant ID for which to retrieve the shared mailboxes.

.PARAMETER UseReportDB
Retrieves the shared mailboxes from the CIPP report database cache instead of live data. Required for 'AllTenants'.

.EXAMPLE
Get-CIPPEnabledSharedMailboxes -CustomerTenantID "contoso.onmicrosoft.com"
Retrieves shared mailboxes with account enabled for the "contoso.onmicrosoft.com" customer tenant ID.

.EXAMPLE
Get-CIPPEnabledSharedMailboxes -CustomerTenantID "AllTenants" -UseReportDB
Retrieves shared mailboxes with account enabled for all tenants from the report database.

#>
function Get-CIPPEnabledSharedMailboxes {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting shared mailboxes with account enabled for $CustomerTenantID"
    $endpoint = '/api/listsharedmailboxaccountenabled'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($UseReportDB.IsPresent) { $params['UseReportDB'] = $true }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
