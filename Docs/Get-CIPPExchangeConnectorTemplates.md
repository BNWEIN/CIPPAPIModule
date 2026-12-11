# Get-CIPPExchangeConnectorTemplates
## SYNOPSIS
Retrieves the Exchange Connector Templates.
## DESCRIPTION
The Get-CIPPExchangeConnectorTemplates function retrieves the Exchange Connector Templates by making a REST API call to the specified endpoint.
# PARAMETERS

## **-ID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Optional. The GUID of a single template to return. Filtered client-side on the GUID property, because the API's own ID lookup returns nothing.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPExchangeConnectorTemplates
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPExchangeConnectorTemplates -ID "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
```

