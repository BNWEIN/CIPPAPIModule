# Get-CIPPSignIns
## SYNOPSIS
Retrieves sign-in information for a specific customer tenant.
## DESCRIPTION
The Get-CIPPSignIns function retrieves sign-in information for a specific customer tenant. It can filter the results based on various criteria such as failed logons.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the ID of the customer tenant for which to retrieve sign-in information. This parameter is mandatory.

  ## **-FailedLogonOnly**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Indicates whether to retrieve only failed logon sign-ins (error code 50126). This parameter is optional. Ignored when -Filter is given.

  ## **-Filter**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies an OData filter for the sign-in results. This parameter is optional. When given it replaces the default filter, so -Days and -FailedLogonOnly are ignored.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Number of days of sign-ins to retrieve. This parameter is optional, defaults to 7 server-side. Ignored when -Filter is given.

  ## **-FailureThreshold**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Only return users with at least this many failed sign-ins. This parameter is optional and only applies together with -FailedLogonOnly.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSignIns -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -failedlogononly

This example retrieves all failed logon sign-ins for the customer tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPSignIns -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -FailedLogonOnly -Days 3 -FailureThreshold 5

This example retrieves the failed logon sign-ins of the last 3 days for users with at least 5 failures.
```

