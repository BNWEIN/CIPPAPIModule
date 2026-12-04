# Set-CIPPSecurityAlert
## SYNOPSIS
Sets the status of a Microsoft security alert.
## DESCRIPTION
Updates the status of a Microsoft Graph security alert (alerts_v2) via the CIPP API endpoint ExecSetSecurityAlert.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-AlertID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The alert id, as listed by Get-CIPPAlertsList.

  ## **-Status**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The new alert status: new, inProgress or resolved.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPSecurityAlert -CustomerTenantID 'contoso.onmicrosoft.com' -AlertID 'da637551227677560813_-961444813' -Status 'resolved'
```
