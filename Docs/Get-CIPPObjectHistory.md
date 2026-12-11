# Get-CIPPObjectHistory
## SYNOPSIS
ListObjectHistory.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListObjectHistory.
# PARAMETERS

## **-ObjectID**
> ![Foo](https://img.shields.io/badge/Type-Guid-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The object ID (GUID) of the tenant object to return the change history for.

  ## **-ObjectType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The type of the object, e.g. 'conditionalAccessPolicy', or an Exchange type ('mailbox', 'sharedMailbox', 'distributionList', 'mailContact') to query the Exchange audit log only. When omitted the type is resolved from the directory.

  ## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant domain or GUID to query.

  ## **-Days**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Optional. Number of days of history to return, 1 to 90. Defaults to 30 server-side.

 #### EXAMPLE 1
```powershell
Get-CIPPObjectHistory -ObjectID '<ObjectID>' -CustomerTenantID '<CustomerTenantID>'
```
 #### EXAMPLE 2
```powershell
Get-CIPPObjectHistory -ObjectID '<ObjectID>' -ObjectType 'conditionalAccessPolicy' -CustomerTenantID '<CustomerTenantID>' -Days 7
```

