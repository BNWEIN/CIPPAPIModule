# Get-CIPPUserCAPolicies
## SYNOPSIS
Retrieves the Conditional Access (CA) policies for a specific user in a customer's tenant.
## DESCRIPTION
The Get-CIPPUserCAPolicies function runs a Conditional Access "What If" evaluation for a user through the CIPP API endpoint "/api/ExecCACheck" and returns the evaluated policies. No sign-in occurs and no policy is changed. The evaluation uses a sign-in to Office 365 Exchange Online with no extra conditions.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The ID of the customer's tenant.

  ## **-UserID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The object ID of the user for whom the CA policies are to be evaluated.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPUserCAPolicies -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc"
```

