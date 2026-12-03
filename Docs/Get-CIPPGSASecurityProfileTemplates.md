# Get-CIPPGSASecurityProfileTemplates
## SYNOPSIS
Gets the saved Global Secure Access security profile templates.
## DESCRIPTION
Calls the /api/ListGSASecurityProfileTemplates endpoint. Returns the saved security profile templates
(priority, state and linked filtering policy templates), or one template when -GUID is given.
# PARAMETERS

## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only this template.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSASecurityProfileTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGSASecurityProfileTemplates -GUID '3c2b1a09-8f7e-4d6c-9b5a-4e3d2c1b0a9f'
```
