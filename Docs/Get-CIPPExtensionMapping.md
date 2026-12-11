# Get-CIPPExtensionMapping
## SYNOPSIS
Retrieves the extension mapping for a specified extension name.
## DESCRIPTION
The Get-CIPPExtensionMapping function calls an API endpoint to get the extension mapping for a given extension name.
The function supports the following extension names: "HaloPSA", "NinjaOne", "NinjaOneFields", "Hudu", "HuduFields", "Sherweb", "Syncro",
"HaloPSAFields", "NinjaOneTicketFields", "HaloPSARequestSources" and "PWPushFields".
# PARAMETERS

## **-ExtensionName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The name of the extension for which to retrieve the mapping. This parameter is mandatory and accepts the following values: "HaloPSA", "NinjaOne", "NinjaOneFields", "Hudu", "HuduFields", "Sherweb", "Syncro", "HaloPSAFields", "NinjaOneTicketFields", "HaloPSARequestSources", "PWPushFields".

  ## **-TicketType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Only used with -ExtensionName HaloPSAFields. The HaloPSA ticket type to scope the returned outcomes and priorities to. When omitted, they follow the ticket type last saved in the HaloPSA settings.

 #### EXAMPLE 1
```powershell
PS C:\>Get-CIPPExtensionMapping -ExtensionName "HaloPSA"
```
 #### EXAMPLE 2
```powershell
PS C:\>Get-CIPPExtensionMapping -ExtensionName "HaloPSAFields" -TicketType "21"
```

