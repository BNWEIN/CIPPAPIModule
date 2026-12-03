# Get-CIPPIntunePolicyFailures
## SYNOPSIS
Lists Intune configuration policies with devices in Error or Conflict.
## DESCRIPTION
Retrieves the Intune configuration policies (settings catalog, device configuration profiles, administrative
templates and endpoint security) that have at least one device in Error or Conflict, via the CIPP API endpoint
/api/ListIntunePolicyFailures. With -PolicyId it returns that policy's affected devices and failing settings.
The response is wrapped in Results.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-PolicyId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Policy id (GUID) to drill into; omit for the list of failing policies.

  ## **-PolicyBaseTypeName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The policy's PolicyBaseTypeName from the list; decides how conflicting policies are looked up.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntunePolicyFailures -CustomerTenantID 'contoso.onmicrosoft.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPIntunePolicyFailures -CustomerTenantID 'contoso.onmicrosoft.com' -PolicyId '3f1c2b4a-0000-0000-0000-000000000000' -PolicyBaseTypeName DeviceManagementConfigurationPolicy
```
