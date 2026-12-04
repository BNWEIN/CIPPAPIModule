# Set-CIPPSafeAttachmentFilter
## SYNOPSIS
Enables or disables a Safe Attachments rule.
## DESCRIPTION
Enables or disables a Safe Attachments rule (Enable-SafeAttachmentRule / Disable-SafeAttachmentRule) via the CIPP API endpoint /api/EditSafeAttachmentsFilter.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Name of the Safe Attachments rule.

  ## **-State**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Enable or Disable.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPSafeAttachmentFilter -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Safe Attachments rule' -State Enable
```
