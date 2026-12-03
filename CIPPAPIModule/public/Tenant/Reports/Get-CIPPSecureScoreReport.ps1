<#
.SYNOPSIS
    Gets the cached Microsoft Secure Score report.
.DESCRIPTION
    Retrieves the latest Microsoft Secure Score per tenant from the CIPP reporting database via the CIPP API
    endpoint /api/ListSecureScoreReport, with no live Graph calls. With -ControlName it returns one tenant's
    cached control profile instead of the report.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants' for every tenant the caller can see.
.PARAMETER IncludeHistory
    Each tenant also carries a History array of the retained daily scores (date / score / percentage).
.PARAMETER IncludeControls
    Each tenant also carries its per-control scores and states as Controls, and the response adds a Catalog of shared control metadata.
.PARAMETER ControlName
    A Secure Score control id (for example 'MFARegistrationV2'). Returns that tenant's cached control profile
    (description, remediation, state history) instead of the report. Needs a single tenant.
.EXAMPLE
    Get-CIPPSecureScoreReport -CustomerTenantID 'AllTenants'
.EXAMPLE
    Get-CIPPSecureScoreReport -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeHistory -IncludeControls
.EXAMPLE
    Get-CIPPSecureScoreReport -CustomerTenantID 'contoso.onmicrosoft.com' -ControlName 'MFARegistrationV2'
#>
function Get-CIPPSecureScoreReport {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeHistory,

        [Parameter(Mandatory = $false)]
        [switch]$IncludeControls,

        [Parameter(Mandatory = $false)]
        [string]$ControlName
    )

    Write-Verbose "Getting secure score report for tenant $CustomerTenantID"

    $endpoint = '/api/ListSecureScoreReport'
    $params = @{
        tenantFilter    = $CustomerTenantID
        includeHistory  = $IncludeHistory.IsPresent
        includeControls = $IncludeControls.IsPresent
        ControlName     = $ControlName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
