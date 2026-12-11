<#
.SYNOPSIS
Gets Exchange transport rules.

.DESCRIPTION
The Get-CIPPTransportRule function retrieves all transport rules configured in Exchange Online for a tenant, or a single rule by ID.
It returns the API response: an object with Results (the rules) and Metadata. With AllTenants the rules come from a cache
that is filled in the background: while it loads, Results is empty and Metadata holds the queue message and queue ID.
Get-CIPPTransportRulesTemplates is available as a backwards-compatible alias.

.PARAMETER CustomerTenantID
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

.PARAMETER Id
Optional. The identity (GUID or name) of a single transport rule to return.

.EXAMPLE
Get-CIPPTransportRule -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
Returns all transport rules configured for the specified tenant.

.EXAMPLE
Get-CIPPTransportRule -CustomerTenantID "12345678-1234-1234-1234-1234567890AB" -Id "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
Returns the single transport rule with that identity.

.NOTES
Requires Exchange.TransportRule.Read permissions.
Transport rules define conditions and actions for email flow in the organization.
#>

function Get-CIPPTransportRule {
    [CmdletBinding()]
    [Alias('Get-CIPPTransportRulesTemplates')]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$Id
    )

    Write-Verbose "Getting transport rules for tenant $CustomerTenantID"

    $endpoint = '/api/ListTransportRules'
    $params = @{
        tenantFilter = $CustomerTenantID
    }
    if ($PSBoundParameters.ContainsKey('Id')) { $params['id'] = $Id }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET
}