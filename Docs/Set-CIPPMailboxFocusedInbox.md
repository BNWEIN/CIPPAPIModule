# Set-CIPPMailboxFocusedInbox
## SYNOPSIS
Turns Focused Inbox on or off for a mailbox.
## DESCRIPTION
Turns Focused Inbox on or off (Set-FocusedInbox) for one mailbox via the CIPP API endpoint /api/ExecSetFocusedInbox.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Mailbox UPN or address.

  ## **-FocusedInboxOn**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
True turns Focused Inbox on, false turns it off.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPMailboxFocusedInbox -CustomerTenantID 'contoso.onmicrosoft.com' -UserID 'user@contoso.com' -FocusedInboxOn $false
```
