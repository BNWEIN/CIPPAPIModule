<#
.SYNOPSIS
    Enables or disables a mailbox inbox rule.
.DESCRIPTION
    Enables or disables one inbox rule (Enable-InboxRule / Disable-InboxRule) via the CIPP API endpoint /api/ExecSetMailboxRule.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserPrincipalName
    The mailbox that owns the rule.
.PARAMETER RuleId
    The rule identity, as returned by Get-CIPPUserMailboxRules. This is the identity the backend acts on.
.PARAMETER RuleName
    Name of the rule, used in the result message and log.
.PARAMETER State
    Enable or Disable.
.EXAMPLE
    Set-CIPPMailboxRule -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -RuleId 'AQAAAJ5dZqA=' -RuleName 'Bad rule' -State Disable
#>
function Set-CIPPMailboxRule {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $true)]
        [string]$RuleId,

        [Parameter(Mandatory = $false)]
        [string]$RuleName,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Enable', 'Disable')]
        [string]$State
    )

    Write-Verbose "Setting mailbox rule $RuleId for $UserPrincipalName to $State in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetMailboxRule'
    $body = @{
        TenantFilter      = $CustomerTenantID
        userPrincipalName = $UserPrincipalName
        ruleId            = $RuleId
        ruleName          = $RuleName
        $State            = $true
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
