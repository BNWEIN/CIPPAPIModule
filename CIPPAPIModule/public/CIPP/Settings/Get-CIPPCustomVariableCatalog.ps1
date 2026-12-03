<#
.SYNOPSIS
    Lists custom variables configured in CIPP for use in templates and automation.

.DESCRIPTION
    Retrieves data from the CIPP API endpoint /api/ListCustomVariables.

.PARAMETER IncludeSystem
    The IncludeSystem value sent to the CIPP API.

.PARAMETER ExcludeGlobalReserved
    The ExcludeGlobalReserved value sent to the CIPP API.

.PARAMETER CustomerTenantID
    Optional. The customer tenant domain or GUID to query; adds that tenant's variables, which override global ones. Omit it to get only the reserved and global variables.

.PARAMETER AllTenants
    Optional. Also lists the names of tenant-specific variables from every tenant you can access, without their values (as used when editing templates).

.EXAMPLE
    Get-CIPPCustomVariableCatalog -IncludeSystem '<IncludeSystem>' -ExcludeGlobalReserved '<ExcludeGlobalReserved>' -CustomerTenantID '<CustomerTenantID>'

.EXAMPLE
    Get-CIPPCustomVariableCatalog -AllTenants
    Lists the reserved and global variables plus the name of every tenant-specific variable.
#>
function Get-CIPPCustomVariableCatalog {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$IncludeSystem,

        [Parameter(Mandatory = $false)]
        [switch]$ExcludeGlobalReserved,

        [Parameter(Mandatory = $false)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [switch]$AllTenants

    )

    Write-Verbose 'Retrieving ListCustomVariables from the CIPP API'

    $endpoint = '/api/ListCustomVariables'
    $params = @{
        includeSystem              = $IncludeSystem.IsPresent
        excludeGlobalReserved      = $ExcludeGlobalReserved.IsPresent
    }
    if ($PSBoundParameters.ContainsKey('CustomerTenantID')) { $params['tenantFilter'] = $CustomerTenantID }
    if ($AllTenants.IsPresent) { $params['allTenants'] = $true }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
