# Get-CIPPIntuneDeploymentStatus
## SYNOPSIS
Lists the per-device and per-user deployment status of one Intune app, policy or script.
## DESCRIPTION
Retrieves the deployment status of one Intune object, like the Device status and User status pages in Intune,
via the CIPP API endpoint /api/ListIntuneDeploymentStatus. The response is wrapped in Results, holding Devices
and Users; either is null when Intune has no status for that side of the object type.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Id of the app, policy or script.

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Graph collection of the object: mobileApps, deviceConfigurations, deviceCompliancePolicies, mobileAppConfigurations, configurationPolicies, groupPolicyConfigurations, intents, deviceManagementScripts, deviceShellScripts, deviceHealthScripts, or an app protection type such as iosManagedAppProtections.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntuneDeploymentStatus -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f1c2b4a-0000-0000-0000-000000000000' -Type configurationPolicies
```
