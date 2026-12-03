# Get-CIPPGuestUsers
## SYNOPSIS
Lists guest users with a lifecycle status.
## DESCRIPTION
Lists all guest accounts in a tenant with a computed lifecycle status (Active, Pending Acceptance, Stale,
Never Signed In, Disabled, or Unknown when the tenant cannot report sign-ins), via the CIPP API endpoint
/api/ListGuestUsers.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID), or 'AllTenants' (always served from the reporting database cache).

  ## **-StaleDays**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Days without any sign-in before an enabled guest is considered stale. Defaults to 90 server-side.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Serve from the reporting database cache instead of live Graph.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGuestUsers -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGuestUsers -CustomerTenantID 'contoso.onmicrosoft.com' -StaleDays 30 -UseReportDB
```
