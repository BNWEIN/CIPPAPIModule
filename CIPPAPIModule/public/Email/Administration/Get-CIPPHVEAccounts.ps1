<#
.SYNOPSIS
Retrieves High Volume Email (HVE) accounts for a specified customer tenant.

.DESCRIPTION
The Get-CIPPHVEAccounts function retrieves High Volume Email (HVE) accounts for a specified customer tenant by making a REST API call to the "/api/ListHVEAccounts" endpoint. It can query live data or cached report database data when UseReportDB is specified.

.PARAMETER CustomerTenantID
The customer tenant ID or default domain name for which to retrieve HVE accounts.

.PARAMETER UseReportDB
When specified, retrieves HVE accounts from the CIPP report database cache instead of live data. Use 'AllTenants' with this switch for cached cross-tenant data.

.PARAMETER Identity
Returns the live details of one HVE account (reply-to address, billing policy, SMTP settings) instead of the list. Takes precedence over -UseReportDB.

.PARAMETER ListBillingPolicies
Returns the tenant's HVE billing policies instead of accounts. Takes precedence over -Identity and -UseReportDB.

.EXAMPLE
Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com"
Retrieves live HVE accounts for the "contoso.onmicrosoft.com" tenant.

.EXAMPLE
Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
Retrieves the cached HVE accounts for the "contoso.onmicrosoft.com" tenant from the report database.

.EXAMPLE
Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -Identity "hve@contoso.com"
Retrieves the details of the HVE account "hve@contoso.com".

.EXAMPLE
Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -ListBillingPolicies
Retrieves the HVE billing policies of the "contoso.onmicrosoft.com" tenant.
#>
function Get-CIPPHVEAccounts {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false)]
        [string]$Identity,
        [Parameter(Mandatory = $false)]
        [switch]$ListBillingPolicies
    )

    Write-Verbose "Getting HVE accounts for $CustomerTenantID"
    $endpoint = '/api/ListHVEAccounts'
    $params = @{
        tenantFilter = $CustomerTenantID
        UseReportDB  = $UseReportDB.IsPresent
    }
    if ($PSBoundParameters.ContainsKey('Identity')) { $params['Identity'] = $Identity }
    if ($ListBillingPolicies.IsPresent) { $params['ListBillingPolicies'] = 'true' }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params -Method GET
}
