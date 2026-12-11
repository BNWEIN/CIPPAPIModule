<#
.SYNOPSIS
    ListAvailableTests.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListAvailableTests: the catalogue of compliance tests CIPP can run (IdentityTests, DevicesTests and CustomTests), not their results.

.EXAMPLE
    Get-CIPPAvailableTests
#>
function Get-CIPPAvailableTests {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Retrieving ListAvailableTests from the CIPP API'

    $endpoint = '/api/ListAvailableTests'

    Invoke-CIPPRestMethod -Endpoint $endpoint
}
