<#
.SYNOPSIS
Retrieves a list of mailboxes for a specified customer tenant ID.

.DESCRIPTION
The Get-CIPPMailboxes function retrieves a list of mailboxes for a specified customer tenant ID. It can also include soft-deleted mailboxes if the -SoftDeletedMailboxes switch is used.

.PARAMETER CustomerTenantID
Specifies the customer tenant ID for which to retrieve the mailbox list.

.PARAMETER SoftDeletedMailboxes
Indicates whether to include soft-deleted mailboxes in the result. By default, this parameter is set to $false.

.PARAMETER UseReportDB
When specified, retrieves the mailbox list from the CIPP report database cache instead of live Exchange Online data. Use 'AllTenants' with this switch for cached cross-tenant data. The parameters below only apply to live reads and are ignored with this switch.

.PARAMETER Minimal
Returns only Id, UPN, displayName and primarySmtpAddress per mailbox, which is much faster.

.PARAMETER Anr
Ambiguous name resolution search passed to Get-Mailbox -Anr (matches names, aliases and addresses).

.PARAMETER Archive
Returns only mailboxes with an archive (Get-Mailbox -Archive).

.PARAMETER Filter
OPATH filter passed to Get-Mailbox -Filter, for example "RecipientTypeDetails -eq 'SharedMailbox'".

.PARAMETER GroupMailbox
Returns Microsoft 365 group mailboxes (Get-Mailbox -GroupMailbox).

.PARAMETER PublicFolder
Returns public folder mailboxes (Get-Mailbox -PublicFolder).

.PARAMETER RecipientTypeDetails
Recipient types passed to Get-Mailbox -RecipientTypeDetails, for example 'SharedMailbox' or 'RoomMailbox'.

.PARAMETER Identity
Returns one mailbox (Get-Mailbox -Identity).

.EXAMPLE
Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com"
Retrieves the list of mailboxes for the "contoso.onmicrosoft.com" tenant.

.EXAMPLE
Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -SoftDeletedMailboxes
Retrieves the list of soft-deleted mailboxes for the "contoso.onmicrosoft.com" tenant.

.EXAMPLE
Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
Retrieves the cached list of mailboxes for the "contoso.onmicrosoft.com" tenant from the report database.

.EXAMPLE
Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -RecipientTypeDetails 'SharedMailbox' -Minimal
Retrieves the address and name of every shared mailbox in the "contoso.onmicrosoft.com" tenant.

.EXAMPLE
Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -Anr 'john'
Retrieves the mailboxes whose name or address matches "john".
#>

function Get-CIPPMailboxes {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [switch]$SoftDeletedMailboxes,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false)]
        [switch]$Minimal,
        [Parameter(Mandatory = $false)]
        [string]$Anr,
        [Parameter(Mandatory = $false)]
        [switch]$Archive,
        [Parameter(Mandatory = $false)]
        [string]$Filter,
        [Parameter(Mandatory = $false)]
        [switch]$GroupMailbox,
        [Parameter(Mandatory = $false)]
        [switch]$PublicFolder,
        [Parameter(Mandatory = $false)]
        [string]$RecipientTypeDetails,
        [Parameter(Mandatory = $false)]
        [string]$Identity
    )

    Write-Verbose "Getting Mailbox List for $CustomerTenantID"
    $endpoint = '/api/ListMailboxes'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    if ($SoftDeletedMailboxes) {
        $params.Add('SoftDeletedMailbox', 'true')
    }
    foreach ($Switch in 'Minimal', 'Archive', 'GroupMailbox', 'PublicFolder') {
        if ($PSBoundParameters[$Switch]) { $params[$Switch] = 'true' }
    }
    foreach ($Key in 'Anr', 'Filter', 'RecipientTypeDetails', 'Identity') {
        if ($PSBoundParameters.ContainsKey($Key)) { $params[$Key] = $PSBoundParameters[$Key] }
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
