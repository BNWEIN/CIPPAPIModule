# Get-CIPPCATemplates
## SYNOPSIS
Retrieves Conditional Access Templates.
## DESCRIPTION
The Get-CIPPCATemplates function retrieves the list of Conditional Access Templates from the specified endpoint.
# PARAMETERS

## **-TemplateID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The GUID of a single template to return, as the list publishes it in its GUID property (some built-in templates use '<guid>.CATemplate.json').

 #### EXAMPLE 1
```powershell
PS > Get-CIPPCATemplates
```
 #### EXAMPLE 2
```powershell
Get-CIPPCATemplates -TemplateID '<GUID>'
```

