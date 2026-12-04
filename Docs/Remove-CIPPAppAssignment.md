# Remove-CIPPAppAssignment
## SYNOPSIS
Removes one assignment from an Intune app.
## DESCRIPTION
Removes a single assignment from an Intune app and keeps the rest, via the CIPP API endpoint ExecRemoveAppAssignment.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to operate on (domain or GUID).

  ## **-AppID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Intune app id.

  ## **-AssignmentID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Id of the assignment to remove.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPAppAssignment -CustomerTenantID 'contoso.onmicrosoft.com' -AppID '98765432-4321-4321-4321-0987654321ba' -AssignmentID '12345678-1234-1234-1234-1234567890ab_0_0'
```
