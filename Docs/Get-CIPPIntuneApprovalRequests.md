# Get-CIPPIntuneApprovalRequests
## SYNOPSIS
Lists Intune multi-admin approval requests.
## DESCRIPTION
Retrieves the multi-admin approval (MAA) requests raised in a tenant via the CIPP API endpoint
/api/ListIntuneApprovalRequests. When an access policy protects a resource type, Intune defers the change and
records it here until a second administrator approves it.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-PendingOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Only return requests still waiting on a decision. Without it the history is included too.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntuneApprovalRequests -CustomerTenantID 'contoso.onmicrosoft.com' -PendingOnly
```
