<#
.SYNOPSIS
    Lists the administrative units of a tenant.
.DESCRIPTION
    Lists the administrative units of a tenant with their membership type, dynamic rule, visibility and whether
    management is restricted to roles scoped to the unit, via the CIPP API endpoint /api/ListAdministrativeUnits.
    Pass -ID to read one unit.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID). AllTenants is not supported.
.PARAMETER ID
    Object id of one administrative unit; leave out to list them all.
.EXAMPLE
    Get-CIPPAdministrativeUnits -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPAdministrativeUnits -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11'
#>
function Get-CIPPAdministrativeUnits {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$ID
    )

    Write-Verbose "Getting administrative units for tenant $CustomerTenantID"

    $endpoint = '/api/ListAdministrativeUnits'
    $params = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
