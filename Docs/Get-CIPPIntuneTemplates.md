# Get-CIPPIntuneTemplates
## SYNOPSIS
Retrieves Intune templates.
## DESCRIPTION
The Get-CIPPIntuneTemplates function retrieves Intune templates using the CIPPRestMethod cmdlet.
# PARAMETERS

## **-TemplateID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Specifies the ID of the template to retrieve. This parameter is optional.

  ## **-View**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, returns each template's parsed policy JSON with displayName, description, Type, package, source, sync state, reusable settings and the standards templates and baselines that use it.

  ## **-Mode**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Set to Tag to list the template packages (tags) instead of the templates, each with its template count and templates. Ignored when -View is specified.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntuneTemplates -TemplateID "12345"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPIntuneTemplates -View
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPIntuneTemplates -Mode Tag
```

