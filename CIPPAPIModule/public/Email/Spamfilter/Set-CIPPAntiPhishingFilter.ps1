<#
.SYNOPSIS
    Enables or disables an anti-phishing rule.
.DESCRIPTION
    Enables or disables an anti-phishing rule (Enable-AntiPhishRule / Disable-AntiPhishRule) via the CIPP API endpoint /api/EditAntiPhishingFilter.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER RuleName
    Name of the anti-phishing rule.
.PARAMETER State
    Enable or Disable.
.EXAMPLE
    Set-CIPPAntiPhishingFilter -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Standard Preset Security Policy' -State Disable
#>
function Set-CIPPAntiPhishingFilter {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$RuleName,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Enable', 'Disable')]
        [string]$State
    )

    Write-Verbose "Setting anti-phishing rule $RuleName to $State in tenant $CustomerTenantID"

    $endpoint = '/api/EditAntiPhishingFilter'
    $body = @{
        tenantFilter = $CustomerTenantID
        RuleName     = $RuleName
        State        = $State
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
