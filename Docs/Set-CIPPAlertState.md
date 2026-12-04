# Set-CIPPAlertState
## SYNOPSIS
Enables or disables a CIPP alert rule.
## DESCRIPTION
Enables or disables an alert rule without deleting it via the CIPP API endpoint /api/ExecToggleAlert.
Works for both audit log alerts and scheduled alert tasks.
# PARAMETERS

## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The alert's RowKey (see Get-CIPPAlertsQueue).

  ## **-EventType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The alert's EventType: 'Audit log Alert' or 'Scheduled Task'. Defaults to Scheduled Task server-side, so an audit log alert needs it.

  ## **-Disabled**
> ![Foo](https://img.shields.io/badge/Type-Boolean-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
$true disables the alert, $false enables it.

 #### EXAMPLE 1
```powershell
PS > Set-CIPPAlertState -ID '0b2a6b1c-1234-4321-abcd-1234567890ab' -EventType 'Audit log Alert' -Disabled $true
```
