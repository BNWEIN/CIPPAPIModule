# Get-CIPPTransportRule
## SYNOPSIS
Gets Exchange transport rules.
## DESCRIPTION
The Get-CIPPTransportRule function retrieves all transport rules configured in Exchange Online for a tenant, or a single rule by ID.
It returns the API response: an object with Results (the rules) and Metadata. With AllTenants the rules come from a cache
that is filled in the background: while it loads, Results is empty and Metadata holds the queue message and queue ID.
Get-CIPPTransportRulesTemplates is available as a backwards-compatible alias.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant where the operation will be performed. This parameter is mandatory for proper data isolation and multi-tenancy compliance.

  ## **-Id**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The identity (GUID or name) of a single transport rule to return.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPTransportRule -CustomerTenantID "12345678-1234-1234-1234-1234567890AB"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPTransportRule -CustomerTenantID "12345678-1234-1234-1234-1234567890AB" -Id "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
```

