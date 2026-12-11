<#
.SYNOPSIS
Runs a read-only Exchange Online cmdlet for a specific customer.

.DESCRIPTION
The Get-CIPPExoRequest function runs a read-only Exchange Online cmdlet (Get-* or Search-*) in the tenant identified by their tenant ID, via the CIPP API endpoint /api/ListExoRequest.
Use -AvailableCmdlets instead of -Cmdlet to list the cmdlets CIPP can run in the tenant.

.PARAMETER CustomerTenantID
The tenant ID of the customer in which to run the cmdlet.

.PARAMETER Cmdlet
The Exchange Online cmdlet to run. Only Get-* and Search-* cmdlets are allowed.

.PARAMETER CmdParams
Optional. Parameters to splat onto the cmdlet, as name/value pairs (e.g. @{ Identity = 'user@contoso.com' }).

.PARAMETER Select
Optional. Comma-separated list of properties to return.

.PARAMETER Anchor
Optional. The mailbox to anchor the request on.

.PARAMETER UseSystemMailbox
Optional. Anchors the request on the system mailbox.

.PARAMETER AvailableCmdlets
Lists the Exchange Online cmdlets available in the tenant instead of running one.

.PARAMETER AsApp
Optional. Runs the request with application permissions.

.PARAMETER Compliance
Optional. Targets the Security & Compliance PowerShell endpoint instead of Exchange Online.

.EXAMPLE
Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-Mailbox' -CmdParams @{ Identity = 'user@contoso.com' } -Select 'DisplayName,PrimarySmtpAddress'
Returns the display name and primary SMTP address of a mailbox.

.EXAMPLE
Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-OrganizationConfig' -Anchor 'user@contoso.com'
Returns the organization config, anchored on a mailbox.

.EXAMPLE
Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-MailboxFolderStatistics' -CmdParams @{ Identity = 'user@contoso.com' } -UseSystemMailbox
Runs the cmdlet anchored on the system mailbox.

.EXAMPLE
Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -AvailableCmdlets -Compliance -AsApp
Lists the Security & Compliance cmdlets available to the application.

.NOTES
Requires appropriate permissions to access Exo request information.
#>

function Get-CIPPExoRequest {
    [CmdletBinding(DefaultParameterSetName = 'Cmdlet')]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true, ParameterSetName = 'Cmdlet')]
        [string]$Cmdlet,

        [Parameter(Mandatory = $false, ParameterSetName = 'Cmdlet')]
        [hashtable]$CmdParams,

        [Parameter(Mandatory = $false, ParameterSetName = 'Cmdlet')]
        [string]$Select,

        [Parameter(Mandatory = $false, ParameterSetName = 'Cmdlet')]
        [string]$Anchor,

        [Parameter(Mandatory = $false, ParameterSetName = 'Cmdlet')]
        [switch]$UseSystemMailbox,

        [Parameter(Mandatory = $true, ParameterSetName = 'AvailableCmdlets')]
        [switch]$AvailableCmdlets,

        [Parameter(Mandatory = $false)]
        [switch]$AsApp,

        [Parameter(Mandatory = $false)]
        [switch]$Compliance
    )

    Write-Verbose "Running Exo request $Cmdlet for customer: $CustomerTenantID"
    $endpoint = '/api/ListExoRequest'
    $body = @{
        TenantFilter = $CustomerTenantID
    }
    if ($AvailableCmdlets.IsPresent) {
        $body['AvailableCmdlets'] = $true
    } elseif (-not $Cmdlet) {
        throw 'Parameter combination is not valid. Provide -Cmdlet or -AvailableCmdlets.'
    } else {
        $body['Cmdlet'] = $Cmdlet
    }
    if ($PSBoundParameters.ContainsKey('CmdParams')) { $body['cmdParams'] = $CmdParams }
    if ($PSBoundParameters.ContainsKey('Select')) { $body['Select'] = $Select }
    if ($PSBoundParameters.ContainsKey('Anchor')) { $body['Anchor'] = $Anchor }
    if ($UseSystemMailbox.IsPresent) { $body['UseSystemMailbox'] = $true }
    if ($AsApp.IsPresent) { $body['AsApp'] = $true }
    if ($Compliance.IsPresent) { $body['Compliance'] = $true }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
