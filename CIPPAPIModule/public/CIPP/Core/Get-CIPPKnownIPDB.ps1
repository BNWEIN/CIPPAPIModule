<#
.SYNOPSIS
Retrieves the Known IP Database.

.DESCRIPTION
The Get-CIPPKnownIPDB function retrieves every entry in the CIPP Known IP Database by making a REST API call to the "/api/listknownipdb" endpoint. The database is not tenant-scoped.

.EXAMPLE
Get-CIPPKnownIPDB
Retrieves the Known IP Database.

.INPUTS
None.

.OUTPUTS
System.Object

.NOTES
This function requires the Invoke-CIPPRestMethod function to be available.

.LINK
Invoke-CIPPRestMethod
#>
function Get-CIPPKnownIPDB {
    [CmdletBinding()]
    Param()

    Write-Verbose 'Getting Known IP Database'
    $endpoint = '/api/listknownipdb'
    Invoke-CIPPRestMethod -Endpoint $endpoint
}