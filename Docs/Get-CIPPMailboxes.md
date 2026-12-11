# Get-CIPPMailboxes
## SYNOPSIS
Retrieves a list of mailboxes for a specified customer tenant ID.
## DESCRIPTION
The Get-CIPPMailboxes function retrieves a list of mailboxes for a specified customer tenant ID. It can also include soft-deleted mailboxes if the -SoftDeletedMailboxes switch is used.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the customer tenant ID for which to retrieve the mailbox list.

  ## **-SoftDeletedMailboxes**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Indicates whether to include soft-deleted mailboxes in the result. By default, this parameter is set to $false.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, retrieves the mailbox list from the CIPP report database cache instead of live Exchange Online data. Use 'AllTenants' with this switch for cached cross-tenant data. The parameters below only apply to live reads and are ignored with this switch.

  ## **-Minimal**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns only Id, UPN, displayName and primarySmtpAddress per mailbox, which is much faster.

  ## **-Anr**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Ambiguous name resolution search passed to Get-Mailbox -Anr (matches names, aliases and addresses).

  ## **-Archive**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns only mailboxes with an archive (Get-Mailbox -Archive).

  ## **-Filter**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
OPATH filter passed to Get-Mailbox -Filter, for example "RecipientTypeDetails -eq 'SharedMailbox'".

  ## **-GroupMailbox**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns Microsoft 365 group mailboxes (Get-Mailbox -GroupMailbox).

  ## **-PublicFolder**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns public folder mailboxes (Get-Mailbox -PublicFolder).

  ## **-RecipientTypeDetails**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Recipient types passed to Get-Mailbox -RecipientTypeDetails, for example 'SharedMailbox' or 'RoomMailbox'.

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Returns one mailbox (Get-Mailbox -Identity).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -SoftDeletedMailboxes
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -RecipientTypeDetails 'SharedMailbox' -Minimal
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPMailboxes -CustomerTenantID "contoso.onmicrosoft.com" -Anr 'john'
```

