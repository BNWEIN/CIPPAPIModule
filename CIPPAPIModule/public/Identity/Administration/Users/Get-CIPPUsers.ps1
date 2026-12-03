<#
.SYNOPSIS
Retrieves user information from the CIPP API.

.DESCRIPTION
The Get-CIPPUsers function is used to retrieve user information from the CIPP API. It can retrieve all users for a specific tenant or retrieve details for a specific user.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant for which to retrieve user information. This parameter is mandatory.

.PARAMETER UserID
Specifies the ID of the user for which to retrieve details. This parameter is optional.

.PARAMETER GraphFilter
Specifies an OData filter passed to Microsoft Graph when listing users live. This parameter is optional. Not applied to cached (-UseReportDB) reads.

.PARAMETER IncludeLogonDetails
Adds the user's last sign-in (from the unified audit log, last 7 days) to the result. This parameter is optional and only applies together with -UserID.

.PARAMETER UseReportDB
Serves the user list from the CIPP reporting database cache instead of live Graph. This parameter is optional and ignored together with -UserID.

.EXAMPLE
Get-CIPPUsers -CustomerTenantID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc"
Retrieves all users for the tenant with ID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc".

.EXAMPLE
Get-CIPPUsers -CustomerTenantID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserID "user@domain.com"
Retrieves details for the user with ID "user@domain.com" in the tenant with ID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc".

.EXAMPLE
Get-CIPPUsers -CustomerTenantID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -GraphFilter "accountEnabled eq false"
Retrieves the disabled users in the tenant.

.EXAMPLE
Get-CIPPUsers -CustomerTenantID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserID "user@domain.com" -IncludeLogonDetails
Retrieves details for the user including the last sign-in.

.EXAMPLE
Get-CIPPUsers -CustomerTenantID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UseReportDB
Retrieves all users for the tenant from the reporting database cache.
#>
function Get-CIPPUsers {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$UserID,
        [Parameter(Mandatory = $false)]
        [string]$GraphFilter,
        [Parameter(Mandatory = $false)]
        [switch]$IncludeLogonDetails,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    if (-not $UserID) {
        Write-Verbose "Getting all users for tenant $CustomerTenantID"
    } else {
        Write-Verbose "Getting user details for user $UserID"
    }
    $endpoint = '/api/Listusers'
    $params = @{
        tenantFilter = $CustomerTenantID
        userId       = $UserID
    }
    if ($PSBoundParameters.ContainsKey('GraphFilter')) { $params.graphFilter = $GraphFilter }
    if ($IncludeLogonDetails.IsPresent) { $params.IncludeLogonDetails = 'true' }
    if ($UseReportDB.IsPresent) { $params.UseReportDB = 'true' }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
