<#
.SYNOPSIS
    Lists the per-device and per-user deployment status of one Intune app, policy or script.
.DESCRIPTION
    Retrieves the deployment status of one Intune object, like the Device status and User status pages in Intune,
    via the CIPP API endpoint /api/ListIntuneDeploymentStatus. The response is wrapped in Results, holding Devices
    and Users; either is null when Intune has no status for that side of the object type.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER ID
    Id of the app, policy or script.
.PARAMETER Type
    Graph collection of the object: mobileApps, deviceConfigurations, deviceCompliancePolicies,
    mobileAppConfigurations, configurationPolicies, groupPolicyConfigurations, intents, deviceManagementScripts,
    deviceShellScripts, deviceHealthScripts, or an app protection type such as iosManagedAppProtections.
.EXAMPLE
    Get-CIPPIntuneDeploymentStatus -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f1c2b4a-0000-0000-0000-000000000000' -Type configurationPolicies
#>
function Get-CIPPIntuneDeploymentStatus {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$ID,

        [Parameter(Mandatory = $true)]
        [string]$Type
    )

    Write-Verbose "Getting deployment status of $Type $ID in tenant $CustomerTenantID"

    $endpoint = '/api/ListIntuneDeploymentStatus'
    $params = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
        Type         = $Type
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
