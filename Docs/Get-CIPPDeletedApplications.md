# Get-CIPPDeletedApplications
## SYNOPSIS
Lists the app registrations and enterprise apps deleted in the last 30 days.
## DESCRIPTION
Calls the /api/ListDeletedApplications endpoint. Lists the app registrations and enterprise apps
(service principals) Entra can still restore. Each row has the days left before Entra removes it for
good, and whether the matching app registration or enterprise app is deleted too: restoring one does
not restore the other.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPDeletedApplications -CustomerTenantID 'contoso.onmicrosoft.com'
```
