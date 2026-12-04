# Set-CIPPMailboxAutoExpandingArchive
## SYNOPSIS
Enables the auto-expanding archive for a mailbox.
## DESCRIPTION
Enables the auto-expanding archive (Enable-Mailbox -AutoExpandingArchive) for a mailbox via the CIPP API endpoint /api/ExecEnableAutoExpandingArchive.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The mailbox identity (UPN, address or ID) to enable the auto-expanding archive on.

  ## **-Username**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Display name for the mailbox, used in the result message and log. Defaults to UserID server-side.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPMailboxAutoExpandingArchive -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com'
```
