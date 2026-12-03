<#
.SYNOPSIS
Retrieves the saved connection filter templates.

.DESCRIPTION
The Get-CIPPConnectionFilterTemplates function retrieves the saved Exchange Online Protection connection filter policy templates. Templates are global, not tenant-scoped.

.EXAMPLE
Get-CIPPConnectionFilterTemplates
Retrieves all connection filter templates.

.NOTES
Requires appropriate permissions to access connection filter templates.
#>

function Get-CIPPConnectionFilterTemplates {
    [CmdletBinding()]
    Param()

    Write-Verbose 'Getting Connection Filter Templates'
    $endpoint = '/api/ListConnectionFilterTemplates'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}
