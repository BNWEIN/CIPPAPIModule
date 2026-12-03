# Get-CIPPIRMConfiguration
## SYNOPSIS
Retrieves the Information Rights Management (IRM) configuration of a tenant.
## DESCRIPTION
Calls /api/ListIRMConfiguration (Get-IRMConfiguration). Shows whether Microsoft Purview Message
Encryption is active and whether an on-premises AD RMS deployment still has to be migrated.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIRMConfiguration -CustomerTenantID 'contoso.onmicrosoft.com'
```
