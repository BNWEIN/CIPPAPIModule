# Get-CIPPSafeLinksPolicyTemplateDetails
## SYNOPSIS
Gets a Safe Links policy template.
## DESCRIPTION
Gets one stored Safe Links policy template by its GUID via the CIPP API endpoint
/api/ListSafeLinksPolicyTemplateDetails. The template is in the Results property.
# PARAMETERS

## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
GUID of the template.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPSafeLinksPolicyTemplateDetails -ID '6b1f8f1e-3a4c-4d2b-9e5f-7c8d9a0b1c2d'
```

