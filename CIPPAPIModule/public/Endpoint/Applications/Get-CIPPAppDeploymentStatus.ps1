<#
.SYNOPSIS
    Lists the per-device and per-user install status of one Intune app.
.DESCRIPTION
    Retrieves the install status of one Intune app, like the Device install status and User install status pages
    in Intune, via the CIPP API endpoint /api/ListAppDeploymentStatus. The response is wrapped in Results, holding
    Devices and Users.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER ID
    Id of the app.
.EXAMPLE
    Get-CIPPAppDeploymentStatus -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f1c2b4a-0000-0000-0000-000000000000'
#>
function Get-CIPPAppDeploymentStatus {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$ID
    )

    Write-Verbose "Getting install status of app $ID in tenant $CustomerTenantID"

    $endpoint = '/api/ListAppDeploymentStatus'
    $params = @{
        tenantFilter = $CustomerTenantID
        ID           = $ID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
