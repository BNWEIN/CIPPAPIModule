# Get-CIPPExoRequest
## SYNOPSIS
Runs a read-only Exchange Online cmdlet for a specific customer.
## DESCRIPTION
The Get-CIPPExoRequest function runs a read-only Exchange Online cmdlet (Get-* or Search-*) in the tenant identified by their tenant ID, via the CIPP API endpoint /api/ListExoRequest.
Use -AvailableCmdlets instead of -Cmdlet to list the cmdlets CIPP can run in the tenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant ID of the customer in which to run the cmdlet.

  ## **-Cmdlet**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The Exchange Online cmdlet to run. Only Get-* and Search-* cmdlets are allowed.

  ## **-CmdParams**
> ![Foo](https://img.shields.io/badge/Type-Hashtable-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Parameters to splat onto the cmdlet, as name/value pairs (e.g. @{ Identity = 'user@contoso.com' }).

  ## **-Select**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. Comma-separated list of properties to return.

  ## **-Anchor**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The mailbox to anchor the request on.

  ## **-UseSystemMailbox**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Anchors the request on the system mailbox.

  ## **-AvailableCmdlets**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Lists the Exchange Online cmdlets available in the tenant instead of running one.

  ## **-AsApp**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Runs the request with application permissions.

  ## **-Compliance**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Targets the Security & Compliance PowerShell endpoint instead of Exchange Online.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-Mailbox' -CmdParams @{ Identity = 'user@contoso.com' } -Select 'DisplayName,PrimarySmtpAddress'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-OrganizationConfig' -Anchor 'user@contoso.com'
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -Cmdlet 'Get-MailboxFolderStatistics' -CmdParams @{ Identity = 'user@contoso.com' } -UseSystemMailbox
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPExoRequest -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -AvailableCmdlets -Compliance -AsApp
```

