# Get-CIPPEnrollmentRestrictions
## SYNOPSIS
Lists a tenant's enrollment (device type) restrictions.
## DESCRIPTION
Retrieves a tenant's enrollment restrictions, one row per restriction as the Intune portal shows them, with
their settings, priority and assignment, via the CIPP API endpoint /api/ListEnrollmentRestrictions. The tenant's
default restriction is listed last on each platform with isDefault true.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-Platform**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Limits the rows to these platforms: android, ios, macOS, tvOS, visionOS, windows.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPEnrollmentRestrictions -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPEnrollmentRestrictions -CustomerTenantID 'contoso.onmicrosoft.com' -Platform windows, ios
```
