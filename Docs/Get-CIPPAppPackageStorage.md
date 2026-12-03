# Get-CIPPAppPackageStorage
## SYNOPSIS
Shows how much storage uploaded app packages use.
## DESCRIPTION
Retrieves one row from the CIPP API endpoint /api/ListAppPackageStorage: UsedBytes, the space packages use in
CIPP's own storage; LimitBytes, the limit on new uploads there (0 when there is none); AccountName, the storage
account connected in Settings (empty when none); and AccountBytes, the space packages use in it.
# PARAMETERS

#### EXAMPLE 1
```powershell
PS > Get-CIPPAppPackageStorage
```
