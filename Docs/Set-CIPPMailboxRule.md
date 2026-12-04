# Set-CIPPMailboxRule
## SYNOPSIS
Enables or disables a mailbox inbox rule.
## DESCRIPTION
Enables or disables one inbox rule (Enable-InboxRule / Disable-InboxRule) via the CIPP API endpoint /api/ExecSetMailboxRule.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The mailbox that owns the rule.

  ## **-RuleId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The rule identity, as returned by Get-CIPPUserMailboxRules. This is the identity the backend acts on.

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the rule, used in the result message and log.

  ## **-State**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Enable or Disable.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPMailboxRule -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -RuleId 'AQAAAJ5dZqA=' -RuleName 'Bad rule' -State Disable
```
