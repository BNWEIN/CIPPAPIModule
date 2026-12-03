# Get-CIPPBreachSearch
## SYNOPSIS
Queues a breach search for a tenant.
## DESCRIPTION
The Get-CIPPBreachSearch function queues a Have I Been Pwned breach search for a tenant through the CIPP API endpoint /api/ExecBreachSearch. The search runs as a background job that can take up to 24 hours: this returns as soon as it is queued, not with the results. Read the results with Get-CIPPBreachesTenant.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBreachSearch -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
```

