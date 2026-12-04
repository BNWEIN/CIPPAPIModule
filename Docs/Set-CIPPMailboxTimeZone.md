# Set-CIPPMailboxTimeZone
## SYNOPSIS
Sets the time zone of a mailbox.
## DESCRIPTION
Sets the mailbox time zone and the working hours time zone to a Windows time zone ID via the CIPP API endpoint /api/ExecSetMailboxTimeZone. Existing calendar items are not moved.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The mailbox identity: its UPN, or its ExchangeGuid together with -UserPrincipalName.

  ## **-UserPrincipalName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The mailbox UPN, used as the Exchange anchor and in the result message. Defaults to Identity server-side, so pass it whenever Identity is not a UPN.

  ## **-TimeZone**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Windows time zone ID to set, e.g. 'British Columbia Standard Time'.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPMailboxTimeZone -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'user@contoso.com' -TimeZone 'Romance Standard Time'
```
