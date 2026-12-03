<#
.SYNOPSIS
    Runs or reads one of CIPP's access checks (permissions, tenant access or GDAP).

.DESCRIPTION
    The Get-CIPPAccessCheck function calls the "/api/ExecAccessChecks" endpoint. Type selects the check: 'Permissions' verifies the SAM application's Graph permissions, 'Tenants' lists the cached access check result per tenant, and 'GDAP' inspects the GDAP relationships and role mappings.
    Results are cached for an hour and served from cache by default. Use -SkipCache to trigger a fresh run; the response then only acknowledges the run, so call again without -SkipCache to read the updated results.

.PARAMETER Type
    The check to run or read: Permissions, Tenants or GDAP.

.PARAMETER CustomerTenantID
    Optional. For the 'Tenants' check, returns only this tenant's cached result (customer ID or default domain). Combine with -SkipCache to re-check that one tenant.

.PARAMETER SkipCache
    Optional. Triggers a fresh run of the check instead of serving the cached result.

.PARAMETER PartnerTenantId
    Optional. Multi-partner setups: the configured partner tenant ID (GUID) to run the check as. Defaults to the primary partner tenant server-side.

.EXAMPLE
    Get-CIPPAccessCheck -Type 'Tenants' -CustomerTenantID "87654321-4321-4321-4321-0987654321BA"
    Returns the cached tenant access check result for the customer tenant ID "87654321-4321-4321-4321-0987654321BA".

.EXAMPLE
    Get-CIPPAccessCheck -Type 'Tenants' -CustomerTenantID "87654321-4321-4321-4321-0987654321BA" -SkipCache
    Re-checks access to that one tenant. Call again without -SkipCache to read the result.

.EXAMPLE
    Get-CIPPAccessCheck -Type 'Permissions'
    Returns the SAM application permission check, from cache when it is less than an hour old.

.EXAMPLE
    Get-CIPPAccessCheck -Type 'GDAP' -PartnerTenantId "11111111-2222-3333-4444-555555555555"
    Returns the GDAP relationship check for a secondary partner tenant.

#>
function Get-CIPPAccessCheck {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [ValidateSet('Permissions', 'Tenants', 'GDAP')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$SkipCache,

        [Parameter(Mandatory = $false)]
        [string]$PartnerTenantId
    )

    Write-Verbose "Running $Type access check"
    $Endpoint = '/api/execaccesschecks'

    $body = @{
        Type = $Type
    }
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $body['TenantId'] = $CustomerTenantID }
    if ($SkipCache.IsPresent) { $body['SkipCache'] = $true }
    if ($PSBoundParameters.ContainsKey('PartnerTenantId')) { $body['partnerTenantId'] = $PartnerTenantId }
    Invoke-CIPPRestMethod -Endpoint $Endpoint -Body $body -Method POST
}
