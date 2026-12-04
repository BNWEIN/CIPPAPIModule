# Remove-CIPPAssignmentFilter
## SYNOPSIS
Deletes an Intune assignment filter.
## DESCRIPTION
Deletes an Intune assignment filter via the CIPP API endpoint ExecAssignmentFilter (Action Delete, its only action).
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-FilterID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The id of the assignment filter to delete.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPAssignmentFilter -CustomerTenantID 'contoso.onmicrosoft.com' -FilterID '98765432-4321-4321-4321-0987654321ba'
```
