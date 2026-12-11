# Get-CIPPAndroidEnrollmentProfiles
## SYNOPSIS
Lists Android Enterprise enrollment profiles.
## DESCRIPTION
Lists the Android Enterprise device owner enrollment profiles of a tenant via the CIPP API endpoint
/api/ListAndroidEnrollmentProfiles. For AOSP profiles where Graph leaves the token fields out of the list,
the token value and QR code are fetched per profile. The profiles are in the Results property.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to list profiles for (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAndroidEnrollmentProfiles -CustomerTenantID 'contoso.onmicrosoft.com'
```

