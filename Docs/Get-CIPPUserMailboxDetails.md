# Get-CIPPUserMailboxDetails
## SYNOPSIS
Retrieves the mailbox details for a specific user in the CIPP system.
## DESCRIPTION
The Get-CIPPUserMailboxDetails function retrieves the mailbox details for a specific user in the CIPP system. It makes an API call to the "/api/listusermailboxdetails" endpoint, passing the customer tenant ID and user ID as parameters.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the customer tenant for which to retrieve the mailbox details.

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the user for which to retrieve the mailbox details.

  ## **-UserMail**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The user's email address, used to check whether the user is on the blocked senders list (BlockedForSpam). Without it the check is not scoped to this user, so BlockedForSpam can be wrong.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPUserMailboxDetails -CustomerTenantID "contoso.onmicrosoft.com" -UserID "user@domain.com"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPUserMailboxDetails -CustomerTenantID "contoso.onmicrosoft.com" -UserID "65be49bb-85cb-4d92-9e34-9e855d0c830c" -UserMail "user@contoso.com"
```

