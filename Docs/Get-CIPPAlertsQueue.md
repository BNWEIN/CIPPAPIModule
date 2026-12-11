# Get-CIPPAlertsQueue
## SYNOPSIS
Retrieves the alerts from the queue.
## DESCRIPTION
The Get-CIPPAlertsQueue function retrieves the configured alert rules (audit log webhook rules and scheduled alert tasks) through the CIPP API endpoint /api/ListAlertsQueue. It takes no tenant: the results cover every tenant the caller is allowed to see.
# PARAMETERS

#### EXAMPLE 1
```powershell
PS > Get-CIPPAlertsQueue
```

