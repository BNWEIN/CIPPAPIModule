# Set-CIPPAntiPhishingFilter
## SYNOPSIS
Enables or disables an anti-phishing rule.
## DESCRIPTION
Enables or disables an anti-phishing rule (Enable-AntiPhishRule / Disable-AntiPhishRule) via the CIPP API endpoint /api/EditAntiPhishingFilter.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-RuleName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Name of the anti-phishing rule.

  ## **-State**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Enable or Disable.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPAntiPhishingFilter -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Standard Preset Security Policy' -State Disable
```
