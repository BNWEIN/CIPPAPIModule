<#
.SYNOPSIS
    Traces a partner user's GDAP access to a customer tenant.
.DESCRIPTION
    Traces, for each of the 15 standard GDAP roles, whether a user in the partner tenant reaches the customer
    tenant through an active GDAP relationship, a mapped security group and (nested) group membership, via the
    CIPP API endpoint /api/ExecGDAPTrace. Read-only: it queries the partner tenant's GDAP relationships, access
    assignments and group memberships. Returns the roles, relationships and a summary of roles with access,
    roles assigned without access and roles missing from every relationship.
.PARAMETER CustomerTenantID
    The customer tenant to trace access to (domain or GUID).
.PARAMETER UserPrincipalName
    The user in the partner tenant whose access is traced (UPN or object id), usually the CIPP SAM user.
.EXAMPLE
    Get-CIPPGDAPAccessTrace -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'cipp-sam@partner.com'
#>
function Get-CIPPGDAPAccessTrace {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName
    )

    Write-Verbose "Tracing GDAP access for $UserPrincipalName to tenant $CustomerTenantID"

    $endpoint = '/api/ExecGDAPTrace'
    $params = @{
        TenantFilter = $CustomerTenantID
        UPN          = $UserPrincipalName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
