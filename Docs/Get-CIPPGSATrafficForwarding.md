# Get-CIPPGSATrafficForwarding
## SYNOPSIS
Gets the Global Secure Access traffic forwarding profiles of a tenant.
## DESCRIPTION
Calls the /api/ListGSATrafficForwarding endpoint. Returns the Microsoft 365, Internet Access and Private
Access traffic forwarding profiles, read live, with who each profile is assigned to, its policy groups,
the remote networks that use it and, for the Internet profile, the custom bypass and acquire
destinations. Each profile also carries the Conditional Access policies that target it and a warning
when the tenant lacks the license the profile needs. A part that could not be read is null and named
in readErrors.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSATrafficForwarding -CustomerTenantID 'contoso.onmicrosoft.com'
```
