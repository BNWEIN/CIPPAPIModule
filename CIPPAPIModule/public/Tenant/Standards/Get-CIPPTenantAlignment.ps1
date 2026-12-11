<#
.SYNOPSIS
Retrieves tenant alignment scores for applied standards.

.DESCRIPTION
The Get-CIPPTenantAlignment function retrieves alignment scores that indicate how well tenants are aligned 
with the applied standards. This includes alignment scores, license missing percentages, and combined scores.

.PARAMETER Granular
Returns one row per tenant per standard (compliance status, current and expected value) instead of one row per tenant per template.

.PARAMETER Summary
Returns only the estate roll-up: overall average, score buckets, the lowest-scoring tenants and pending-deviation totals. Overrides Granular.

.EXAMPLE
Get-CIPPTenantAlignment
Retrieves tenant alignment data for all managed tenants.

.EXAMPLE
Get-CIPPTenantAlignment -Granular
Retrieves the alignment of every tenant per standard.

.EXAMPLE
Get-CIPPTenantAlignment -Summary
Retrieves the estate-wide alignment summary.

.NOTES
This function provides insights into how well tenants comply with configured standards.
Alignment scores help identify tenants that may need attention or remediation.
#>

function Get-CIPPTenantAlignment {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Granular,

        [Parameter(Mandatory = $false)]
        [switch]$Summary
    )

    Write-Verbose "Retrieving tenant alignment data"

    $endpoint = '/api/ListTenantAlignment'
    $params = @{}
    if ($Granular.IsPresent) { $params.granular = 'true' }
    if ($Summary.IsPresent) { $params.summary = 'true' }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
