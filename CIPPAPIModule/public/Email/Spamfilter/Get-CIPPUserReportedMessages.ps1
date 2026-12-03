<#
.SYNOPSIS
    Lists user reported messages (Outlook Report button) for a tenant.
.DESCRIPTION
    Calls /api/ListUserReportedMessages. The response holds Results and Metadata. Source AuditLog (the
    default) reads the unified audit log one two-week window per call: Metadata.nextLink is the start
    of the returned window, pass it back as -NextLink for the window before it (up to 180 days back).
    Source Submissions reads the Defender Submissions list from Graph in one call.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.PARAMETER Source
    AuditLog or Submissions. Defaults to AuditLog server-side.
.PARAMETER NextLink
    Metadata.nextLink from a previous AuditLog call, to read the preceding two-week window.
.EXAMPLE
    Get-CIPPUserReportedMessages -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPUserReportedMessages -CustomerTenantID 'contoso.onmicrosoft.com' -Source Submissions
#>
function Get-CIPPUserReportedMessages {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('AuditLog', 'Submissions')]
        [string]$Source,

        [Parameter(Mandatory = $false)]
        [string]$NextLink
    )

    Write-Verbose "Getting user reported messages for $CustomerTenantID"

    $endpoint = '/api/ListUserReportedMessages'
    $params = @{
        tenantFilter = $CustomerTenantID
        Source       = $Source
    }
    # An empty nextLink would not parse as a date
    if ($NextLink) { $params.nextLink = $NextLink }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
