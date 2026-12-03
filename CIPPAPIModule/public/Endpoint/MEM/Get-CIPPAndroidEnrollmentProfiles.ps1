<#
.SYNOPSIS
    Lists Android Enterprise enrollment profiles.
.DESCRIPTION
    Lists the Android Enterprise device owner enrollment profiles of a tenant via the CIPP API endpoint
    /api/ListAndroidEnrollmentProfiles. For AOSP profiles where Graph leaves the token fields out of the list,
    the token value and QR code are fetched per profile. The profiles are in the Results property.
.PARAMETER CustomerTenantID
    The tenant to list profiles for (domain or GUID).
.EXAMPLE
    Get-CIPPAndroidEnrollmentProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPAndroidEnrollmentProfiles {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Android enrollment profiles for tenant $CustomerTenantID"

    $endpoint = '/api/ListAndroidEnrollmentProfiles'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
