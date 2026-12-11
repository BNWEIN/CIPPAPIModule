<#
.SYNOPSIS
Retrieves the Exchange Connector Templates.

.DESCRIPTION
The Get-CIPPExchangeConnectorTemplates function retrieves the Exchange Connector Templates by making a REST API call to the specified endpoint.

.PARAMETER ID
Optional. The GUID of a single template to return. Filtered client-side on the GUID property, because the API's own ID lookup returns nothing.

.EXAMPLE
Get-CIPPExchangeConnectorTemplates
This example demonstrates how to use the Get-CIPPExchangeConnectorTemplates function to retrieve the Exchange Connector Templates.

.EXAMPLE
Get-CIPPExchangeConnectorTemplates -ID "0f1e2d3c-4b5a-6978-8796-a5b4c3d2e1f0"
Returns the single Exchange Connector Template with that GUID.

#>

function Get-CIPPExchangeConnectorTemplates {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$ID
    )

    Write-Verbose 'Getting Exchange Connectors Templates'
    $endpoint = '/api/listexconnectortemplates'

    # ponytail: the API's ID filter matches RowKey on rows that only carry GUID, so filter here; send ID once the backend is fixed
    $templates = Invoke-CIPPRestMethod -Endpoint $endpoint
    if ($PSBoundParameters.ContainsKey('ID')) { $templates = $templates | Where-Object GUID -EQ $ID }
    $templates
}
