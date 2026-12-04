# Remove-CIPPGDAPRoleMapping
## SYNOPSIS
Removes a GDAP role mapping from CIPP.
## DESCRIPTION
Deletes a GDAP role-to-group mapping from CIPP's GDAPRoles table via the CIPP API endpoint
/api/ExecDeleteGDAPRoleMapping. The security group itself is not deleted.
# PARAMETERS

## **-GroupId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
ID of the mapped security group (the mapping's RowKey, see Get-CIPPGDAPRoles).

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPGDAPRoleMapping -GroupId '12345678-1234-1234-1234-1234567890ab'
```
