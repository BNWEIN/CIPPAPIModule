# Get-CIPPGSAFilteringPolicyTemplates
## SYNOPSIS
Gets the saved Global Secure Access web content filtering policy templates.
## DESCRIPTION
Calls the /api/ListGSAFilteringPolicyTemplates endpoint. Returns the saved web content filtering policy
templates (name, action and rules), or one template when -GUID is given.
# PARAMETERS

## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only this template.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSAFilteringPolicyTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPGSAFilteringPolicyTemplates -GUID '3c2b1a09-8f7e-4d6c-9b5a-4e3d2c1b0a9f'
```
