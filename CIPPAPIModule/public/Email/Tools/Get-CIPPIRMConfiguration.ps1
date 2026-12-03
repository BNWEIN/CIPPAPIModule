<#
.SYNOPSIS
    Retrieves the Information Rights Management (IRM) configuration of a tenant.
.DESCRIPTION
    Calls /api/ListIRMConfiguration (Get-IRMConfiguration). Shows whether Microsoft Purview Message
    Encryption is active and whether an on-premises AD RMS deployment still has to be migrated.
.PARAMETER CustomerTenantID
    The tenant to read (domain or GUID).
.EXAMPLE
    Get-CIPPIRMConfiguration -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPIRMConfiguration {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting IRM configuration for $CustomerTenantID"

    $endpoint = '/api/ListIRMConfiguration'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
