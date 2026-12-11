<#
.SYNOPSIS
Retrieves Conditional Access Templates.

.DESCRIPTION
The Get-CIPPCATemplates function retrieves the list of Conditional Access Templates from the specified endpoint.

.PARAMETER TemplateID
The GUID of a single template to return, as the list publishes it in its GUID property (some built-in templates use '<guid>.CATemplate.json').

.EXAMPLE
Get-CIPPCATemplates
Retrieves the list of Conditional Access Templates.

.EXAMPLE
Get-CIPPCATemplates -TemplateID '<GUID>'
Retrieves a single Conditional Access Template.

#>

function Get-CIPPCATemplates {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$TemplateID
    )
    Write-Verbose 'Getting Conditional Access Templates'
    $endpoint = '/api/listcatemplates'
    $params = @{}
    if ($PSBoundParameters.ContainsKey('TemplateID')) { $params.id = $TemplateID }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params

}
