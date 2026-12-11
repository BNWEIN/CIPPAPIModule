<#
.SYNOPSIS
    Lists new user default templates.
.DESCRIPTION
    Lists the default templates for new user creation (default domain, usage location, licenses and so on) via
    the CIPP API endpoint /api/ListNewUserDefaults. Returns the templates stored for the tenant, plus the
    templates stored for all tenants when -IncludeAllTenants is set.
.PARAMETER CustomerTenantID
    The tenant to list templates for (domain or GUID). Use 'AllTenants' to list only the templates stored for
    all tenants.
.PARAMETER IncludeAllTenants
    Also return the templates stored for all tenants. Without it only the tenant's own templates are returned.
.PARAMETER ID
    Return only the template with this GUID.
.EXAMPLE
    Get-CIPPNewUserDefaults -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPNewUserDefaults -CustomerTenantID 'contoso.onmicrosoft.com' -IncludeAllTenants -ID '70f93ad2-40d3-45cd-acac-8b84e25680af'
#>
function Get-CIPPNewUserDefaults {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeAllTenants,

        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$ID
    )

    Write-Verbose "Getting new user default templates for tenant $CustomerTenantID"

    $endpoint = '/api/ListNewUserDefaults'
    # includeAllTenants is sent either way: the backend includes the all-tenants templates unless it reads False
    $params = @{
        TenantFilter      = $CustomerTenantID
        includeAllTenants = $IncludeAllTenants.IsPresent
        ID                = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
