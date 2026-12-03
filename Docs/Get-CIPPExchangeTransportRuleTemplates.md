# Get-CIPPExchangeTransportRuleTemplates
## SYNOPSIS
Retrieves Exchange Transport Rule Templates.
## DESCRIPTION
The Get-CIPPExchangeTransportRuleTemplates function calls the CIPP API to retrieve a list of Exchange Transport Rule Templates.
# PARAMETERS

## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The GUID of one template to return.

  ## **-NoJson**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Optional. Returns only the name and GUID of each template instead of the full rule definition.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPExchangeTransportRuleTemplates
```
 #### EXAMPLE 2
```powershell
Get-CIPPExchangeTransportRuleTemplates -ID '<TemplateGUID>'
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPExchangeTransportRuleTemplates -NoJson
```

