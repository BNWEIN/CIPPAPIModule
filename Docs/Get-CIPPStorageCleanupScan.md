# Get-CIPPStorageCleanupScan
## SYNOPSIS
Gets the cached SharePoint storage cleanup scan for a tenant.
## DESCRIPTION
Reads the cached storage cleanup scan (per-site document libraries with version estimates and recycle bin
totals) via the CIPP API endpoint /api/ListStorageCleanupScan. Returns a summary plus a scans map keyed by
site URL. No live enumeration is performed; the data comes from the StorageCleanupScan cache.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read the scan for (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPStorageCleanupScan -CustomerTenantID 'contoso.onmicrosoft.com'
```
