<#
.SYNOPSIS
    Removes a partner organisation from a tenant's cross-tenant access settings.
.DESCRIPTION
    Deletes the partner-specific cross-tenant access configuration via the CIPP API endpoint
    /api/RemoveCrossTenantPartner, so the tenant's default settings apply to that organisation again.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER PartnerTenantId
    Tenant ID of the partner organisation to remove.
.EXAMPLE
    Remove-CIPPCrossTenantPartner -CustomerTenantID 'contoso.onmicrosoft.com' -PartnerTenantId '12345678-1234-1234-1234-1234567890ab'
#>
function Remove-CIPPCrossTenantPartner {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$PartnerTenantId
    )

    Write-Verbose "Removing cross-tenant partner $PartnerTenantId from tenant $CustomerTenantID"

    $endpoint = '/api/RemoveCrossTenantPartner'
    $body = @{
        tenantFilter    = $CustomerTenantID
        partnerTenantId = $PartnerTenantId
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
