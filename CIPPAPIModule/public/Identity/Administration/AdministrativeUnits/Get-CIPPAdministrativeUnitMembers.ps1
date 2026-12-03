<#
.SYNOPSIS
    Lists the members of an administrative unit.
.DESCRIPTION
    Lists the users, groups and devices in an administrative unit, via the CIPP API endpoint
    /api/ListAdministrativeUnitMembers.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID). AllTenants is not supported.
.PARAMETER ID
    Object id of the administrative unit.
.EXAMPLE
    Get-CIPPAdministrativeUnitMembers -CustomerTenantID 'contoso.onmicrosoft.com' -ID '0f6f1c8e-6b8a-4c55-9f7e-2a1d6b9e4c11'
#>
function Get-CIPPAdministrativeUnitMembers {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ID
    )

    Write-Verbose "Getting members of administrative unit $ID in tenant $CustomerTenantID"

    $endpoint = '/api/ListAdministrativeUnitMembers'
    $params = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
