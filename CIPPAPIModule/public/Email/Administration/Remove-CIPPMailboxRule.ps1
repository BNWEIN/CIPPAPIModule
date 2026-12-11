<#
.SYNOPSIS
    Removes a mailbox inbox rule.
.DESCRIPTION
    Removes one inbox rule (Remove-InboxRule) via the CIPP API endpoint /api/ExecRemoveMailboxRule.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER UserPrincipalName
    The mailbox that owns the rule.
.PARAMETER RuleId
    The rule identity, as returned by Get-CIPPUserMailboxRules. This is the identity the backend deletes by.
.PARAMETER RuleName
    Name of the rule, used in the result message and log.
.EXAMPLE
    Remove-CIPPMailboxRule -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -RuleId 'AQAAAJ5dZqA=' -RuleName 'Bad rule'
#>
function Remove-CIPPMailboxRule {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$UserPrincipalName,

        [Parameter(Mandatory = $true)]
        [string]$RuleId,

        [Parameter(Mandatory = $false)]
        [string]$RuleName
    )

    Write-Verbose "Removing mailbox rule $RuleId for $UserPrincipalName in tenant $CustomerTenantID"

    $endpoint = '/api/ExecRemoveMailboxRule'
    $body = @{
        TenantFilter      = $CustomerTenantID
        userPrincipalName = $UserPrincipalName
        ruleId            = $RuleId
        ruleName          = $RuleName
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
