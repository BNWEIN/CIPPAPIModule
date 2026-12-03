# Get-CIPPPIMRoleSettingsTemplates
## SYNOPSIS
Lists saved PIM role settings templates.
## DESCRIPTION
Lists saved Privileged Identity Management role settings templates, via the CIPP API endpoint
/api/ListPIMRoleSettingsTemplates. A template names a set of roles and the activation, eligibility, assignment,
approval and notification rules to enforce on them; the PIMRoleSettings standard deploys a template to tenants.
Each row is graded against the secure floor (meetsSecureFloor, floorIssues).
# PARAMETERS

## **-GUID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Return only the template with this GUID.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPPIMRoleSettingsTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPPIMRoleSettingsTemplates -GUID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
```
