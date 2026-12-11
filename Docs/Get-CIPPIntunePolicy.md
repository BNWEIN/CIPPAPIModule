# Get-CIPPIntunePolicy
## SYNOPSIS
Retrieves Intune policies for a specific customer.
## DESCRIPTION
The Get-CIPPIntunePolicy function retrieves Intune policies for a specific customer based on the provided parameters. It uses the Invoke-CIPPRestMethod function to make the request to the API.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the customer's tenant.

  ## **-PolicyID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The ID of the policy. This parameter is optional.

  ## **-Urlname**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The URL name. This parameter is optional.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, retrieves the Intune policy list from the CIPP report database cache instead of live Microsoft Graph data. Only applies to the list view (when no -PolicyID is supplied). Use 'AllTenants' with this switch for cached cross-tenant data.

  ## **-DefinitionIds**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
One or more group policy (ADMX) definition IDs to look up, returned with their presentations. Sets -Urlname to GroupPolicyDefinitions and needs no -PolicyID.

  ## **-IncludeSettingDefinitions**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified with -PolicyID, also returns the setting definitions: for Urlname ConfigurationPolicies each setting's definitions, for GroupPolicyConfigurations the definition values with their presentation values.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -PolicyID "policy123" -Urlname "example"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UseReportDB
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -PolicyID "policy123" -Urlname "ConfigurationPolicies" -IncludeSettingDefinitions
```
 #### EXAMPLE 5
```powershell
PS > Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -DefinitionIds "0c7a9b4e-1f2d-4a8b-9c3e-5d6f7a8b9c0d", "1d8b0c5f-2e3a-4b9c-8d4f-6e7a8b9c0d1e"
```

