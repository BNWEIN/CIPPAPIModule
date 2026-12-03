# Get-CIPPAppleEnrollmentProfiles
## SYNOPSIS
Lists Apple Automated Device Enrollment tokens and enrollment profiles.
## DESCRIPTION
Lists the Apple Automated Device Enrollment (ADE/DEP) tokens of a tenant and the enrollment profiles under
each token via the CIPP API endpoint /api/ListAppleEnrollmentProfiles. The Results property holds Tokens
(with daysUntilExpiration and isExpired added) and Profiles (with platform and token details added).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list tokens and profiles for (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAppleEnrollmentProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
```

