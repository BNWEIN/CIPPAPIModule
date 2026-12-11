# Get-CIPPBECPhishingSpread
## SYNOPSIS
Lists who else received mail from a sender, from message-trace metadata.
## DESCRIPTION
Walks the message trace for the last N days for a sender (optionally narrowed by a subject fragment) and groups
the recipients: address, internal or external, message count, first and last delivery and the subjects seen,
via the CIPP API endpoint /api/ListBECPhishingSpread. Metadata only, no message content is read.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to trace in (domain or GUID).

  ## **-Sender**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The sender address to trace.

  ## **-Subject**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional subject fragment to narrow the trace (case-insensitive contains).

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Look-back in days (1-90). Defaults to 7 server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBECPhishingSpread -CustomerTenantID 'contoso.onmicrosoft.com' -Sender 'bad@example.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBECPhishingSpread -CustomerTenantID 'contoso.onmicrosoft.com' -Sender 'bad@example.com' -Subject 'invoice' -Days 30
```
