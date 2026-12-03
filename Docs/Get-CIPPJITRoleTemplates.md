# Get-CIPPJITRoleTemplates
## SYNOPSIS
Lists JIT Role Templates.
## DESCRIPTION
Lists JIT Role Templates, named allow-lists of directory roles used to restrict which roles a CIPP custom role
may assign via JIT Admin, via the CIPP API endpoint /api/ListJITRoleTemplates.
# PARAMETERS

## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the template with this GUID.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPJITRoleTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPJITRoleTemplates -GUID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
```
