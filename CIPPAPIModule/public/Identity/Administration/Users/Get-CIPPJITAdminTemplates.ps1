<#
.SYNOPSIS
    Lists JIT Admin templates.
.DESCRIPTION
    Lists Just-in-Time admin templates, saved settings for temporary admin role assignments, via the CIPP API
    endpoint /api/ListJITAdminTemplates. Returns the templates stored for the tenant, plus the templates stored
    for all tenants when -IncludeAllTenants is set.
.PARAMETER CustomerTenantID
    The tenant to list templates for (domain or GUID). Use 'AllTenants' to list only the templates stored for
    all tenants.
.PARAMETER IncludeAllTenants
    Also return the templates stored for all tenants. Without it only the tenant's own templates are returned.
.PARAMETER GUID
    Return only the template with this GUID.
.EXAMPLE
    Get-CIPPJITAdminTemplates -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPJITAdminTemplates -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeAllTenants -GUID '4efa8774-e77c-47b9-84d8-53e139b37b49'
#>
function Get-CIPPJITAdminTemplates {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeAllTenants,

        [Parameter(Mandatory = $false)]
        [string]$GUID,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting JIT Admin templates for tenant $CustomerTenantID"

    $endpoint = '/api/ListJITAdminTemplates'
    # includeAllTenants is sent either way: the backend includes the all-tenants templates unless it reads False
    $params = @{
        TenantFilter      = $CustomerTenantID
        includeAllTenants = $IncludeAllTenants.IsPresent
        GUID              = $GUID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
