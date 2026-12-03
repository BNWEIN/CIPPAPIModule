# Get-CIPPBreachesAccount
## SYNOPSIS
Gets account breach information.
## DESCRIPTION
The Get-CIPPBreachesAccount function retrieves information about potential security breaches associated with accounts in CIPP.
# PARAMETERS

## **-AccountOrDomain**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the account or domain to check for breaches against Have I Been Pwned. The endpoint is not tenant-scoped.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBreachesAccount -AccountOrDomain "user@contoso.com"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBreachesAccount -AccountOrDomain "contoso.com"
```

