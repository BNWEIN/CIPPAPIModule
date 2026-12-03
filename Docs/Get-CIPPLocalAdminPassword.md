# Get-CIPPLocalAdminPassword
## SYNOPSIS
Retrieves the local admin password for a specified computer.
## DESCRIPTION
The Get-CIPPLocalAdminPassword function retrieves the local admin password for a specified computer in the CIPP project. It makes a REST API request to the CIPP API endpoint to fetch the password.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the customer tenant.

  ## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The GUID of the computer for which to retrieve the local admin password: the Entra device ID for Windows, the Intune managed device ID for macOS.

  ## **-Platform**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The device platform: Windows or macOS. Defaults to Windows server-side.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPLocalAdminPassword -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -guid "abcdefg"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPLocalAdminPassword -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -guid "01234567-89ab-cdef-0123-456789abcdef" -Platform macOS
```

