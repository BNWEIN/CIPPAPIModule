<#
.SYNOPSIS
Retrieves a list of OneDrive sites for a specified customer tenant.

.DESCRIPTION
The Get-CIPPOneDriveList function retrieves a list of OneDrive sites for a specified customer tenant. It uses the Invoke-CIPPRestMethod function to make a REST API call to retrieve the sites.

.PARAMETER CustomerTenantID
The ID of the customer tenant for which to retrieve the OneDrive sites.

.PARAMETER urlonly
Specifies whether to return only the URLs of the OneDrive sites. If this switch is used, only the URLs will be returned.

.EXAMPLE
PS> Get-CIPPOneDriveList -CustomerTenantID "example.com"

Retrieves a list of OneDrive sites for the customer tenant with the ID "example.com".

.EXAMPLE
PS> Get-CIPPOneDriveList -CustomerTenantID "example.com" -urlonly

Retrieves a list of OneDrive site URLs for the customer tenant with the ID "example.com".

.PARAMETER UseReportDB
When specified, retrieves OneDrive usage from the CIPP report database cache instead of live data. Use 'AllTenants' with this switch for cached cross-tenant data.

.EXAMPLE
PS> Get-CIPPOneDriveList -CustomerTenantID "example.com" -UseReportDB

Retrieves cached OneDrive usage for the customer tenant with the ID "example.com" from the report database.

#>
function Get-CIPPOneDriveList {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [switch]$urlonly,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB
    )

    Write-Verbose "Getting sites for $CustomerTenantID"
    $endpoint = '/api/listsites'
    $params = @{
        tenantFilter = $CustomerTenantID
        type         = 'OneDriveUsageAccount'
        UseReportDB  = $UseReportDB.IsPresent
    }

    if ($urlonly) {
        $params.URLOnly = 'true'
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
