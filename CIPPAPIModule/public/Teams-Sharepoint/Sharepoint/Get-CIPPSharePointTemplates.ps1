<#
.SYNOPSIS
    Lists saved SharePoint provisioning templates.
.DESCRIPTION
    Lists the SharePoint provisioning templates saved in CIPP (site templates and their document libraries)
    via the CIPP API endpoint /api/ListSharePointTemplates. Templates are not tenant-scoped.
.EXAMPLE
    Get-CIPPSharePointTemplates
#>
function Get-CIPPSharePointTemplates {
    [CmdletBinding()]
    param ()

    Write-Verbose 'Getting SharePoint templates'

    $endpoint = '/api/ListSharePointTemplates'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
