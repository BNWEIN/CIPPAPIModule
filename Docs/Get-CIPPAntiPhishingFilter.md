# Get-CIPPAntiPhishingFilter
## SYNOPSIS
Gets anti-phishing filters.
## DESCRIPTION
The Get-CIPPAntiPhishingFilter function retrieves anti-phishing policies and rules configured in Exchange Online for a tenant.
The output combines policy settings with their associated rules.
Get-CIPPPhishPolicies is available as a backwards-compatible alias.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAntiPhishingFilter -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
```

