<#
.SYNOPSIS
    Lists Intune configuration policies with devices in Error or Conflict.
.DESCRIPTION
    Retrieves the Intune configuration policies (settings catalog, device configuration profiles, administrative
    templates and endpoint security) that have at least one device in Error or Conflict, via the CIPP API endpoint
    /api/ListIntunePolicyFailures. With -PolicyId it returns that policy's affected devices and failing settings.
    The response is wrapped in Results.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER PolicyId
    Policy id (GUID) to drill into; omit for the list of failing policies.
.PARAMETER PolicyBaseTypeName
    The policy's PolicyBaseTypeName from the list; decides how conflicting policies are looked up.
.EXAMPLE
    Get-CIPPIntunePolicyFailures -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPIntunePolicyFailures -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '3f1c2b4a-0000-0000-0000-000000000000' -PolicyBaseTypeName DeviceManagementConfigurationPolicy
#>
function Get-CIPPIntunePolicyFailures {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$PolicyId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Microsoft.Management.Services.Api.DeviceConfiguration', 'DeviceManagementConfigurationPolicy', 'DeviceConfigurationAdmxPolicy', 'Microsoft.Management.Services.Api.DeviceManagementIntent')]
        [string]$PolicyBaseTypeName
    )

    Write-Verbose "Getting Intune policy failures for tenant $CustomerTenantID"

    $endpoint = '/api/ListIntunePolicyFailures'
    $params = @{
        tenantFilter       = $CustomerTenantID
        policyId           = $PolicyId
        policyBaseTypeName = $PolicyBaseTypeName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
