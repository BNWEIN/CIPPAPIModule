<#
.SYNOPSIS
    Lists the cached Microsoft Defender for Endpoint device inventory.
.DESCRIPTION
    Retrieves the cached Defender for Endpoint device inventory for a tenant, including devices onboarded without
    Intune: sensor health, onboarding status, risk and exposure, last report time and antivirus health, via the CIPP
    API endpoint /api/ListDefenderMachines. Always reads the reporting database cache.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID), or 'AllTenants'.
.EXAMPLE
    Get-CIPPDefenderMachines -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPDefenderMachines {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Defender machines for tenant $CustomerTenantID"

    $endpoint = '/api/ListDefenderMachines'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
