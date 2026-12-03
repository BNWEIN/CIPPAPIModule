# Get-CIPPAppDeploymentStatus
## SYNOPSIS
Lists the per-device and per-user install status of one Intune app.
## DESCRIPTION
Retrieves the install status of one Intune app, like the Device install status and User install status pages
in Intune, via the CIPP API endpoint /api/ListAppDeploymentStatus. The response is wrapped in Results, holding
Devices and Users.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Id of the app.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPAppDeploymentStatus -CustomerTenantID 'contoso.onmicrosoft.com' -ID '3f1c2b4a-0000-0000-0000-000000000000'
```
