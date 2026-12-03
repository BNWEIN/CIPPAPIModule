<#
.SYNOPSIS
    Lists Apple Automated Device Enrollment tokens and enrollment profiles.
.DESCRIPTION
    Lists the Apple Automated Device Enrollment (ADE/DEP) tokens of a tenant and the enrollment profiles under
    each token via the CIPP API endpoint /api/ListAppleEnrollmentProfiles. The Results property holds Tokens
    (with daysUntilExpiration and isExpired added) and Profiles (with platform and token details added).
.PARAMETER CustomerTenantID
    The tenant to list tokens and profiles for (domain or GUID).
.EXAMPLE
    Get-CIPPAppleEnrollmentProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
#>
function Get-CIPPAppleEnrollmentProfiles {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID
    )

    Write-Verbose "Getting Apple enrollment profiles for tenant $CustomerTenantID"

    $endpoint = '/api/ListAppleEnrollmentProfiles'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
