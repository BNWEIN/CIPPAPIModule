<#
.SYNOPSIS
    Gets the details of a Safe Links policy and/or rule.
.DESCRIPTION
    Gets a Safe Links policy (Get-SafeLinksPolicy) and/or rule (Get-SafeLinksRule) from Exchange Online via the
    CIPP API endpoint /api/ListSafeLinksPolicyDetails. Give -PolicyName, -RuleName or both; the API rejects a
    call with neither.
.PARAMETER CustomerTenantID
    The tenant the policy lives in (domain or GUID).
.PARAMETER PolicyName
    Name of the Safe Links policy to return.
.PARAMETER RuleName
    Name of the Safe Links rule to return.
.EXAMPLE
    Get-CIPPSafeLinksPolicyDetails -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyName 'Built-In Protection Policy'
.EXAMPLE
    Get-CIPPSafeLinksPolicyDetails -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyName 'Staff policy' -RuleName 'Staff rule'
#>
function Get-CIPPSafeLinksPolicyDetails {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$PolicyName,

        [Parameter(Mandatory = $false)]
        [string]$RuleName
    )

    Write-Verbose "Getting Safe Links policy details for tenant $CustomerTenantID"

    $endpoint = '/api/ListSafeLinksPolicyDetails'
    $params = @{
        tenantFilter = $CustomerTenantID
        PolicyName   = $PolicyName
        RuleName     = $RuleName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
