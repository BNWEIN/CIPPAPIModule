# Get-CIPPJITAllowedRoles
## SYNOPSIS
Gets the directory roles the calling user may assign via JIT Admin.
## DESCRIPTION
Returns the directory roles the calling user (the API client) is permitted to assign via JIT Admin, based on
the JIT Role Template(s) attached to its CIPP custom role(s), via the CIPP API endpoint /api/ListJITAllowedRoles.
Restricted = false means the full role catalog is available.
# PARAMETERS

#### EXAMPLE 1
```powershell
PS > Get-CIPPJITAllowedRoles
```
