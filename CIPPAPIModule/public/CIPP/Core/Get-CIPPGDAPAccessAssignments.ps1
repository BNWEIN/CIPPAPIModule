<#
.SYNOPSIS
Retrieves GDAP access assignments for a specific customer.

.DESCRIPTION
The Get-CIPPGDAPAccessAssignments function retrieves GDAP access assignments for a specific customer identified by their tenant ID.

.PARAMETER Id
The ID of the GDAP relationship whose access assignments to retrieve.

.PARAMETER PartnerTenantId
Optional. Multi-partner setups: the configured partner tenant ID that owns the relationship. Defaults to the primary partner tenant server-side.

.EXAMPLE
Get-CIPPGDAPAccessAssignments -Id "12345"
Retrieves the GDAP access assignments with the given assignment ID "12345".

.EXAMPLE
Get-CIPPGDAPAccessAssignments -Id "12345" -PartnerTenantId "11111111-2222-3333-4444-555555555555"
Retrieves the access assignments of a relationship owned by a secondary partner tenant.

.NOTES
Requires appropriate permissions to access GDAP access assignments.
#>

function Get-CIPPGDAPAccessAssignments {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [string]$PartnerTenantId
    )

    Write-Verbose "Getting GDAP Access Assignments for ID: $Id"
    $endpoint = '/api/ListGDAPAccessAssignments'
    $params = @{
        Id = $Id
    }
    if ($PSBoundParameters.ContainsKey('PartnerTenantId')) { $params['partnerTenantId'] = $PartnerTenantId }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
