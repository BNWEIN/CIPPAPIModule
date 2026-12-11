# Remove-CIPPUserTrustedBlockedSender
## SYNOPSIS
Removes one entry from a mailbox's trusted or blocked senders list.
## DESCRIPTION
Removes a sender or domain from the mailbox junk email configuration (Set-MailboxJunkEmailConfiguration), via the
CIPP API endpoint /api/RemoveTrustedBlockedSender.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The mailbox to change.

  ## **-TypeProperty**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The list to remove from: TrustedSendersAndDomains or BlockedSendersAndDomains (the TypeProperty column of Get-CIPPUserTrustedBlockedSenders).

  ## **-Value**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The sender address or domain to remove.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPUserTrustedBlockedSender -CustomerTenantID 'contoso.onmicrosoft.com' -UserPrincipalName 'user@contoso.com' -TypeProperty 'BlockedSendersAndDomains' -Value 'spam.example'
```
