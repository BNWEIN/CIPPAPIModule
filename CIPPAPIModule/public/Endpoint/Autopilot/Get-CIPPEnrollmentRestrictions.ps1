<#
.SYNOPSIS
    Lists a tenant's enrollment (device type) restrictions.
.DESCRIPTION
    Retrieves a tenant's enrollment restrictions, one row per restriction as the Intune portal shows them, with
    their settings, priority and assignment, via the CIPP API endpoint /api/ListEnrollmentRestrictions. The tenant's
    default restriction is listed last on each platform with isDefault true.
.PARAMETER CustomerTenantID
    The tenant to query (domain or GUID).
.PARAMETER Platform
    Limits the rows to these platforms: android, ios, macOS, tvOS, visionOS, windows.
.EXAMPLE
    Get-CIPPEnrollmentRestrictions -CustomerTenantID 'contoso.onmicrosoft.com'
.EXAMPLE
    Get-CIPPEnrollmentRestrictions -CustomerTenantID 'contoso.onmicrosoft.com' -Platform windows, ios
#>
function Get-CIPPEnrollmentRestrictions {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [ValidateSet('android', 'ios', 'macOS', 'tvOS', 'visionOS', 'windows')]
        [string[]]$Platform
    )

    Write-Verbose "Getting enrollment restrictions for tenant $CustomerTenantID"

    $endpoint = '/api/ListEnrollmentRestrictions'
    $params = @{
        tenantFilter = $CustomerTenantID
        platform     = $Platform -join ','
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
