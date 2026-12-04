<#
.SYNOPSIS
    Removes the Global Administrator role from a GDAP relationship.
.DESCRIPTION
    Removes the Global Administrator role from an active GDAP relationship via the CIPP API endpoint
    /api/ExecGDAPRemoveGArole.
.PARAMETER GDAPID
    ID of the GDAP relationship (see Get-CIPPGDAPRelationships).
.PARAMETER PartnerTenantId
    Multi-partner: the relationship's source partner tenant ID. Defaults to the primary partner server-side,
    also when the value is not a known partner tenant.
.EXAMPLE
    Remove-CIPPGDAPGlobalAdminRole -GDAPID '59a6b837-2c8d-4f91-93e1-746cd82b1e37-a9d8b5e2-73cf-41a5-8de7-134f62b0c6e9'
#>
function Remove-CIPPGDAPGlobalAdminRole {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$GDAPID,

        [Parameter(Mandatory = $false)]
        [string]$PartnerTenantId
    )

    Write-Verbose "Removing Global Administrator role from GDAP relationship $GDAPID"

    $endpoint = '/api/ExecGDAPRemoveGArole'
    $body = @{
        GDAPId = $GDAPID
    }
    if ($PartnerTenantId) { $body.partnerTenantId = $PartnerTenantId }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
