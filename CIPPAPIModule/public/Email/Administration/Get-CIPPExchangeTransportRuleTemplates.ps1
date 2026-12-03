<#
.SYNOPSIS
    Retrieves Exchange Transport Rule Templates.

.DESCRIPTION
    The Get-CIPPExchangeTransportRuleTemplates function calls the CIPP API to retrieve a list of Exchange Transport Rule Templates.

.PARAMETER ID
    Optional. The GUID of one template to return.

.PARAMETER NoJson
    Optional. Returns only the name and GUID of each template instead of the full rule definition.

.EXAMPLE
    Get-CIPPExchangeTransportRuleTemplates
    This example retrieves the Exchange Transport Rule Templates using the CIPP API.

.EXAMPLE
    Get-CIPPExchangeTransportRuleTemplates -ID '<TemplateGUID>'
    This example retrieves one Exchange Transport Rule Template.

.EXAMPLE
    Get-CIPPExchangeTransportRuleTemplates -NoJson
    This example lists the name and GUID of every Exchange Transport Rule Template.
#>
function Get-CIPPExchangeTransportRuleTemplates {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$ID,

        [Parameter(Mandatory = $false)]
        [switch]$NoJson
    )

    Write-Verbose 'Getting Exchange Transport Rules Templates'
    $endpoint = '/api/ListTransportRulesTemplates'
    $params = @{}
    if ($PSBoundParameters.ContainsKey('ID')) { $params['ID'] = $ID }
    if ($NoJson.IsPresent) { $params['noJson'] = 'true' }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
