# Remove-CIPPMailboxRule
## SYNOPSIS
Removes a mailbox inbox rule.
## DESCRIPTION
Removes one inbox rule (Remove-InboxRule) via the CIPP API endpoint /api/ExecRemoveMailboxRule.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The mailbox that owns the rule.

  ## **-RuleId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The rule identity, as returned by Get-CIPPUserMailboxRules. This is the identity the backend deletes by.

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Name of the rule, used in the result message and log.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPMailboxRule -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -RuleId 'AQAAAJ5dZqA=' -RuleName 'Bad rule'
```
