# Get-CIPPUserReportedMessages
## SYNOPSIS
Lists user reported messages (Outlook Report button) for a tenant.
## DESCRIPTION
Calls /api/ListUserReportedMessages. The response holds Results and Metadata. Source AuditLog (the
default) reads the unified audit log one two-week window per call: Metadata.nextLink is the start
of the returned window, pass it back as -NextLink for the window before it (up to 180 days back).
Source Submissions reads the Defender Submissions list from Graph in one call.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

  ## **-Source**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
AuditLog or Submissions. Defaults to AuditLog server-side.

  ## **-NextLink**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Metadata.nextLink from a previous AuditLog call, to read the preceding two-week window.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPUserReportedMessages -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPUserReportedMessages -CustomerTenantID 'contoso.onmicrosoft.com' -Source Submissions
```
