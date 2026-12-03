# Get-CIPPBECCheck
## SYNOPSIS
Performs a BEC (Business Email Compromise) check for a user.
## DESCRIPTION
The Get-CIPPBECCheck function queues a new BEC investigation for a user (POST to /api/ExecBECCheck),
then polls the run by its GUID every 10 seconds until it finishes and returns the results.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the customer's tenant.

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The object ID of the user to investigate.

  ## **-UserName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's UPN, stored on the run and used by the collectors.

  ## **-WindowDays**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Days of history the run covers, ending now (1-30). Defaults server-side to 7 days, or 30 when the user holds Entra ID P1/P2.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPBECCheck -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserName "john.doe@contoso.com"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPBECCheck -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserName "john.doe@contoso.com" -WindowDays 14
```

