<#
.SYNOPSIS
Retrieves Intune templates.

.DESCRIPTION
The Get-CIPPIntuneTemplates function retrieves Intune templates using the CIPPRestMethod cmdlet.

.PARAMETER TemplateID
Specifies the ID of the template to retrieve. This parameter is optional.

.PARAMETER View
When specified, returns each template's parsed policy JSON with displayName, description, Type, package, source, sync state, reusable settings and the standards templates and baselines that use it.

.PARAMETER Mode
Set to Tag to list the template packages (tags) instead of the templates, each with its template count and templates. Ignored when -View is specified.

.EXAMPLE
Get-CIPPIntuneTemplates -TemplateID "12345"
Retrieves the Intune template with the ID "12345".

.EXAMPLE
Get-CIPPIntuneTemplates -View
Retrieves all Intune templates in the parsed view, including where each template is used.

.EXAMPLE
Get-CIPPIntuneTemplates -Mode Tag
Retrieves the Intune template packages.

#>
function Get-CIPPIntuneTemplates {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $false)]
        [string]$TemplateID,
        [Parameter(Mandatory = $false)]
        [switch]$View,
        [Parameter(Mandatory = $false)]
        [ValidateSet('Tag')]
        [string]$Mode
    )

    if ($Mode -and ($TemplateID -or $View.IsPresent)) {
        throw 'Parameter combination is not valid. -Mode returns tag groups and cannot be combined with -TemplateID or -View.'
    }
    Write-Verbose 'Getting Intune Templates'
    $endpoint = '/api/listintunetemplates'
    $params = @{
        id           = $TemplateID
    }
    if ($View.IsPresent) { $params.View = $true }
    if ($PSBoundParameters.ContainsKey('Mode')) { $params.mode = $Mode }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}