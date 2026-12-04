<#
.SYNOPSIS
    Deletes a Safe Links rule and/or its policy.
.DESCRIPTION
    Deletes a Safe Links rule (Remove-SafeLinksRule) and/or a Safe Links policy (Remove-SafeLinksPolicy) via the CIPP API endpoint /api/ExecDeleteSafeLinksPolicy. Whichever name is omitted is skipped server-side; supply at least one.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER PolicyName
    Name of the Safe Links policy to delete.
.PARAMETER RuleName
    Name of the Safe Links rule to delete.
.EXAMPLE
    Remove-CIPPSafeLinksPolicy -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Contoso Safe Links' -PolicyName 'Contoso Safe Links'
#>
function Remove-CIPPSafeLinksPolicy {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $false)]
        [string]$PolicyName,

        [Parameter(Mandatory = $false)]
        [string]$RuleName
    )

    if (-not $PolicyName -and -not $RuleName) { throw 'Supply PolicyName, RuleName or both.' }

    Write-Verbose "Deleting Safe Links rule '$RuleName' / policy '$PolicyName' in tenant $CustomerTenantID"

    $endpoint = '/api/ExecDeleteSafeLinksPolicy'
    $body = @{
        tenantFilter = $CustomerTenantID
        PolicyName   = $PolicyName
        RuleName     = $RuleName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
