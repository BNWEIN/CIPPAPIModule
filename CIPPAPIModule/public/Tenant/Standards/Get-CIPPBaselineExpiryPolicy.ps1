<#
.SYNOPSIS
    Gets the expiry policy for accepted baseline deviations.
.DESCRIPTION
    Retrieves the instance-wide default and maximum expiry, in days, for accepted baseline deviations and tenant
    overrides via the CIPP API endpoint /api/ListBaselineExpiryPolicy. 0 means no default or no maximum.
    Not tenant-scoped.
.EXAMPLE
    Get-CIPPBaselineExpiryPolicy
#>
function Get-CIPPBaselineExpiryPolicy {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting baseline deviation expiry policy'

    $endpoint = '/api/ListBaselineExpiryPolicy'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
