<#
.SYNOPSIS
    Sets the source of authority of a user, group or contact.
.DESCRIPTION
    Patches onPremisesSyncBehavior.isCloudManaged on a user, group or contact, via the CIPP API endpoint
    /api/ExecSetCloudManaged. $true makes the object cloud-managed, $false hands it back to on-premises.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER ID
    The object id of the user, group or contact.
.PARAMETER Type
    The object type: User, Group or Contact.
.PARAMETER IsCloudManaged
    $true for cloud-managed, $false for on-premises managed.
.PARAMETER DisplayName
    Display name of the object, used in the result message and log only.
.EXAMPLE
    Set-CIPPCloudManaged -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Type 'User' -IsCloudManaged $true -DisplayName 'Jane Doe'
#>
function Set-CIPPCloudManaged {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$ID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('User', 'Group', 'Contact')]
        [string]$Type,

        [Parameter(Mandatory = $true)]
        [bool]$IsCloudManaged,

        [Parameter(Mandatory = $false)]
        [string]$DisplayName
    )

    Write-Verbose "Setting $Type $ID cloud-managed to $IsCloudManaged in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetCloudManaged'
    $body = @{
        tenantFilter   = $CustomerTenantID
        ID             = $ID
        type           = $Type
        isCloudManaged = $IsCloudManaged
        displayName    = $DisplayName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
