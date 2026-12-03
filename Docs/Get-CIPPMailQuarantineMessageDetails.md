# Get-CIPPMailQuarantineMessageDetails
## SYNOPSIS
Retrieves the Defender analysis details of a quarantined message.
## DESCRIPTION
Calls /api/ListMailQuarantineMessageDetails. Returns threats, delivery, authentication, URLs and
attachments from the Graph analyzedEmails API, falling back to parsing the message headers for
tenants without Defender for Office 365 Plan 2. The response holds Results and Metadata.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the message is quarantined in (domain or GUID).

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The quarantine message Identity (NetworkMessageId\RecipientGuid), as returned by Get-CIPPMailQuarantine.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMailQuarantineMessageDetails -CustomerTenantID 'contoso.onmicrosoft.com' -Identity 'c14401cf-aa9a-465b-cfd5-08d0f0d1993f\4c2ca98e-94ea-db3a-7eb8-3b63657d4db7'
```
