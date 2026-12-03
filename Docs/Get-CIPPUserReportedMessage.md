# Get-CIPPUserReportedMessage
## SYNOPSIS
Retrieves the raw EML content of a user reported message.
## DESCRIPTION
Calls /api/ListUserReportedMessage. Tries the quarantine store first (Export-QuarantineMessage),
then reads the message from the recipient's or reporter's mailbox via Graph. Returns
InternetMessageId, Message (EML text), EmlBase64, Header and Source (Quarantine or Mailbox).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the message was reported in (domain or GUID).

  ## **-InternetMessageId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The Internet Message ID of the reported message, as returned by Get-CIPPUserReportedMessages.

  ## **-RecipientEmail**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Mailbox to read the message from when it is not in quarantine.

  ## **-ReporterEmail**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Second mailbox to try when it is not in quarantine (the user who reported it).

 #### EXAMPLE 1
```powershell
Get-CIPPUserReportedMessage -CustomerTenantID 'contoso.onmicrosoft.com' -InternetMessageId '<abc123@mail.example.com>' -RecipientEmail 'user@contoso.com'
```
