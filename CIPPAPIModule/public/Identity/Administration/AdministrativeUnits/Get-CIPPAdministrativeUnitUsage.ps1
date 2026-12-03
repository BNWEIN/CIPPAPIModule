<#
.SYNOPSIS
    Lists what an administrative unit is used for.
.DESCRIPTION
    Lists the Entra role assignments scoped to an administrative unit (active and PIM eligible) and the Exchange
    role assignments scoped to it, for admins and for apps (RBAC for Applications), via the CIPP API endpoint
    /api/ListAdministrativeUnitUsage. Exchange is read best effort: when it cannot be read, only the Entra rows
    are returned.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID). AllTenants is not supported.
.PARAMETER ID
    Object id of the administrative unit.
.PARAMETER DisplayName
    Display name of the unit, used to match Exchange assignments that report the unit by name.
.EXAMPLE
    Get-CIPPAdministrativeUnitUsage -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11' -DisplayName 'Sales'
#>
function Get-CIPPAdministrativeUnitUsage {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ID,

        [Parameter(Mandatory = $false)]
        [string]$DisplayName
    )

    Write-Verbose "Getting usage of administrative unit $ID in tenant $CustomerTenantID"

    $endpoint = '/api/ListAdministrativeUnitUsage'
    $params = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
        displayName  = $DisplayName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
