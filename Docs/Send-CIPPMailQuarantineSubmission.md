# Send-CIPPMailQuarantineSubmission
## SYNOPSIS
Submits a quarantined message to Microsoft for review.
## DESCRIPTION
Exports a quarantined message and submits it to Microsoft as an email threat submission (Graph security/threatSubmission/emailThreats) via the CIPP API endpoint /api/ExecMailQuarantineSubmit.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The quarantine message Identity, as returned by Get-CIPPMailQuarantine.

  ## **-RecipientAddress**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Recipient address of the quarantined message.

  ## **-Category**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Submission category: notJunk, spam, phishing or malware.

 #### EXAMPLE 1
```powershell
PS > Send-CIPPMailQuarantineSubmission -CustomerTenantID 'contoso.onmicrosoft.com' -Identity '4c4b1e0f-...\a1b2c3d4-...' -RecipientAddress 'user@contoso.com' -Category notJunk
```
