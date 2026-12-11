# Get-CIPPKnownIPDB
## SYNOPSIS
Retrieves the Known IP Database.
## DESCRIPTION
The Get-CIPPKnownIPDB function retrieves every entry in the CIPP Known IP Database by making a REST API call to the "/api/listknownipdb" endpoint. The database is not tenant-scoped.
# PARAMETERS

#### EXAMPLE 1
```powershell
PS > Get-CIPPKnownIPDB
```

