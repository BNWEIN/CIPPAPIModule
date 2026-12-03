# Get-CIPPJITAdminRequests
## SYNOPSIS
Lists JIT Admin approval requests.
## DESCRIPTION
Lists JIT Admin requests that went through the approval flow, with their decisions and whether the calling user
can approve them, via the CIPP API endpoint /api/ListJITAdminRequests.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain), or 'AllTenants'.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPJITAdminRequests -CustomerTenantID 'AllTenants'
```
