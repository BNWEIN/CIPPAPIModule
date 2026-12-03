<#
.SYNOPSIS
    Retrieves the extension mapping for a specified extension name.

.DESCRIPTION
    The Get-CIPPExtensionMapping function calls an API endpoint to get the extension mapping for a given extension name.
    The function supports the following extension names: "HaloPSA", "NinjaOne", "NinjaOneFields", "Hudu", "HuduFields", "Sherweb", "Syncro",
    "HaloPSAFields", "NinjaOneTicketFields", "HaloPSARequestSources" and "PWPushFields".

.PARAMETER ExtensionName
    The name of the extension for which to retrieve the mapping. This parameter is mandatory and accepts the following values:
    "HaloPSA", "NinjaOne", "NinjaOneFields", "Hudu", "HuduFields", "Sherweb", "Syncro", "HaloPSAFields", "NinjaOneTicketFields",
    "HaloPSARequestSources", "PWPushFields".

.PARAMETER TicketType
    Only used with -ExtensionName HaloPSAFields. The HaloPSA ticket type to scope the returned outcomes and priorities to.
    When omitted, they follow the ticket type last saved in the HaloPSA settings.

.EXAMPLE
    PS C:\> Get-CIPPExtensionMapping -ExtensionName "HaloPSA"
    This example retrieves the extension mapping for the "HaloPSA" extension.

.EXAMPLE
    PS C:\> Get-CIPPExtensionMapping -ExtensionName "HaloPSAFields" -TicketType "21"
    This example retrieves the HaloPSA ticket types, plus the outcomes and priorities for ticket type 21.

.NOTES
    This function uses the Invoke-CIPPRestMethod cmdlet to call the API endpoint.
#>
function Get-CIPPExtensionMapping {
    [CmdletBinding()]
    Param(
    [Parameter(Mandatory = $true)]
    [ValidateSet(
        "HaloPSA", 
        "NinjaOne", 
        "NinjaOneFields", 
        "Hudu", 
        "HuduFields",
        "Sherweb",
        "Syncro",
        "HaloPSAFields",
        "NinjaOneTicketFields",
        "HaloPSARequestSources",
        "PWPushFields")]
    [string]$ExtensionName,
    [Parameter(Mandatory = $false)]
    [string]$TicketType
)

    Write-Verbose 'Getting Extension Mapping'

    $endpoint = '/api/ExecExtensionMapping'
    $params = @{
        List = $ExtensionName
    }
    if ($PSBoundParameters.ContainsKey('TicketType')) { $params.TicketType = $TicketType }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
