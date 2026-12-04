# Invoke-CIPPDeletedApplicationAction
## SYNOPSIS
Restores or permanently deletes a deleted application.
## DESCRIPTION
Restores or permanently deletes a deleted app registration or enterprise app (service principal) via the
CIPP API endpoint /api/ExecDeletedApplication. Other deleted object kinds (users, groups) are refused.
Restoring an app registration does not restore its enterprise app or the other way round.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID). Must be a single tenant.

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Object ID of the deleted application or service principal (see Get-CIPPDeletedApplications).

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Restore or Delete (permanent).

 #### EXAMPLE 1
```powershell
PS > Invoke-CIPPDeletedApplicationAction -CustomerTenantID 'contoso.onmicrosoft.com' -ID '12345678-1234-1234-1234-1234567890ab' -Action Restore
```
