<#
.SYNOPSIS
    Duplicates a Conditional Access policy within a tenant.
.DESCRIPTION
    Creates a copy of an existing Conditional Access policy in the same tenant via the CIPP API endpoint
    /api/AddCAPolicyClone.
.PARAMETER CustomerTenantID
    The tenant the source policy lives in (domain or GUID); the copy is created in the same tenant.
.PARAMETER ID
    ID of the Conditional Access policy to duplicate.
.PARAMETER NewDisplayName
    Display name for the new policy; must differ from every existing policy name in the tenant.
.PARAMETER State
    State of the new policy: disabled, enabledForReportingButNotEnforced, enabled or sameAsSource.
    Defaults to disabled server-side.
.EXAMPLE
    New-CIPPCAPolicyClone -CustomerTenantID 'contoso.onmicrosoft.com' -ID '98765432-4321-4321-4321-ba0987654321' -NewDisplayName 'Require MFA - copy'
.EXAMPLE
    New-CIPPCAPolicyClone -CustomerTenantID 'contoso.onmicrosoft.com' -ID '98765432-4321-4321-4321-ba0987654321' -NewDisplayName 'Require MFA - report only' -State enabledForReportingButNotEnforced
#>
function New-CIPPCAPolicyClone {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [guid]$ID,

        [Parameter(Mandatory = $true)]
        [string]$NewDisplayName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('disabled', 'enabledForReportingButNotEnforced', 'enabled', 'sameAsSource')]
        [string]$State
    )

    Write-Verbose "Duplicating Conditional Access policy $ID as '$NewDisplayName' in tenant $CustomerTenantID"

    $endpoint = '/api/AddCAPolicyClone'
    $body = @{
        tenantFilter   = $CustomerTenantID
        ID             = $ID
        newDisplayName = $NewDisplayName
    }
    if ($State) { $body.state = $State }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
