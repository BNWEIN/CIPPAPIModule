# Get-CIPPMailQuarantineMessageHeader
## SYNOPSIS
Retrieves the message headers of a quarantined message.
## DESCRIPTION
Calls /api/ListMailQuarantineMessageHeader (Get-QuarantineMessageHeader).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the message is quarantined in (domain or GUID).

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The quarantine message Identity (NetworkMessageId\RecipientGuid), as returned by Get-CIPPMailQuarantine.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMailQuarantineMessageHeader -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'c14401cf-aa9a-465b-cfd5-08d0f0d1993f\4c2ca98e-94ea-db3a-7eb8-3b63657d4db7'
```
