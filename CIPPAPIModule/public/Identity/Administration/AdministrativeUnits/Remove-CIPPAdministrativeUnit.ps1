<#
.SYNOPSIS
    Deletes an administrative unit.
.DESCRIPTION
    Deletes an administrative unit, via the CIPP API endpoint /api/RemoveAdministrativeUnit. Its members are not
    deleted, but every role assignment scoped to the unit stops applying. The unit can be restored from the Entra
    recycle bin for 30 days.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID). AllTenants is rejected.
.PARAMETER ID
    Object id of the administrative unit.
.PARAMETER DisplayName
    Display name of the unit, used in the result message and log only.
.EXAMPLE
    Remove-CIPPAdministrativeUnit -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -DisplayName 'Sales'
#>
function Remove-CIPPAdministrativeUnit {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ID,

        [Parameter(Mandatory = $false)]
        [string]$DisplayName
    )

    Write-Verbose "Removing administrative unit $ID in tenant $CustomerTenantID"

    $endpoint = '/api/RemoveAdministrativeUnit'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
    }
    # the backend falls back to the id for its message only when displayName is absent, not empty
    if ($DisplayName) { $body.displayName = $DisplayName }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
