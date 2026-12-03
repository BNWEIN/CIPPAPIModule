<#
.SYNOPSIS
Gets account breach information.

.DESCRIPTION
The Get-CIPPBreachesAccount function retrieves information about potential security breaches associated with accounts in CIPP.

.PARAMETER AccountOrDomain
Specifies the account or domain to check for breaches against Have I Been Pwned. The endpoint is not tenant-scoped.

.EXAMPLE
Get-CIPPBreachesAccount -AccountOrDomain "user@contoso.com"
Retrieves breach information for the specified account.

.EXAMPLE
Get-CIPPBreachesAccount -AccountOrDomain "contoso.com"
Retrieves breach information for the specified domain.

.NOTES
Requires appropriate permissions to view security breach information.
#>

function Get-CIPPBreachesAccount {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$AccountOrDomain
    )

    Write-Verbose "Getting breach information for $AccountOrDomain"

    $endpoint = '/api/ListBreachesAccount'
    $params = @{
        account = $AccountOrDomain
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET
}