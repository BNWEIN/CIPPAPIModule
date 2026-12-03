# Get-CIPPIncidentList
## SYNOPSIS
Retrieves a list of incidents for a specific customer.
## DESCRIPTION
The Get-CIPPIncidentList function retrieves a list of incidents for a specific customer identified by their tenant ID.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant ID of the customer for whom to retrieve the incidents.

  ## **-StartDate**
> ![Foo](https://img.shields.io/badge/Type-DateTime-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only return incidents created on or after this date. Optional, sent to the API as YYYYMMDD.

  ## **-EndDate**
> ![Foo](https://img.shields.io/badge/Type-DateTime-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only return incidents created on or before this date. Optional, sent to the API as YYYYMMDD.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIncidentList -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPIncidentList -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -StartDate (Get-Date).AddDays(-30) -EndDate (Get-Date)
```

