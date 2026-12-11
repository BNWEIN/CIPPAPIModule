# Get-CIPPMessageCenterMessages
## SYNOPSIS
Lists Microsoft 365 message center messages for a tenant.
## DESCRIPTION
Retrieves the Microsoft 365 message center messages via the CIPP API endpoint /api/ListMessageCenterMessages:
change notices, feature announcements and retirements, planned changes and action-required posts, with
category, severity, services, tags and action-required-by dates. For AllTenants each message is returned once
with the tenants it was posted to (Tenants, TenantCount).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID), or 'AllTenants'.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Serve from the reporting database cache instead of live Graph. Much faster, especially for AllTenants.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPMessageCenterMessages -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPMessageCenterMessages -CustomerTenantID 'AllTenants' -UseReportDB
```
