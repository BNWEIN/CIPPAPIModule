# Set-CIPPSecureScoreControl
## SYNOPSIS
Sets the resolution state of a Secure Score control.
## DESCRIPTION
Marks a Microsoft Secure Score control as resolved by a third party, ignored (risk accepted) or default
via the CIPP API endpoint /api/ExecUpdateSecureScore. Defender controls (scid_*) are refused by the backend.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-ControlName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Name of the Secure Score control profile to update, for example AdminMFAV2.

  ## **-ResolutionType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
ThirdParty (mark as completed, receive points), Ignored (risk accepted, no points) or Default (points only if Microsoft detects the control as completed).

  ## **-Reason**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Reason for the change, stored as the comment on the control state update.

  ## **-VendorInformation**
> ![Foo](https://img.shields.io/badge/Type-Object-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The control's vendorInformation value as returned with the control profile. Optional.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPSecureScoreControl -CustomerTenantID 'contoso.onmicrosoft.com' -ControlName 'AdminMFAV2' -ResolutionType ThirdParty -Reason 'MFA enforced by third-party IdP'
```
