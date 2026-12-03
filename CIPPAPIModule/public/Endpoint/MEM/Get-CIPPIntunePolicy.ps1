<#
.SYNOPSIS
Retrieves Intune policies for a specific customer.

.DESCRIPTION
The Get-CIPPIntunePolicy function retrieves Intune policies for a specific customer based on the provided parameters. It uses the Invoke-CIPPRestMethod function to make the request to the API.

.PARAMETER CustomerTenantID
The ID of the customer's tenant.

.PARAMETER PolicyID
The ID of the policy. This parameter is optional.

.PARAMETER Urlname
The URL name. This parameter is optional.

.PARAMETER UseReportDB
When specified, retrieves the Intune policy list from the CIPP report database cache instead of live Microsoft Graph data. Only applies to the list view (when no -PolicyID is supplied). Use 'AllTenants' with this switch for cached cross-tenant data.

.PARAMETER DefinitionIds
One or more group policy (ADMX) definition IDs to look up, returned with their presentations. Sets -Urlname to GroupPolicyDefinitions and needs no -PolicyID.

.PARAMETER IncludeSettingDefinitions
When specified with -PolicyID, also returns the setting definitions: for Urlname ConfigurationPolicies each setting's definitions, for GroupPolicyConfigurations the definition values with their presentation values.

.EXAMPLE
Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -PolicyID "policy123" -Urlname "example"
This example retrieves the Intune policies for the customer with the tenant ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778", using the policy ID "policy123" and the URL name "example".

.EXAMPLE
Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
This example retrieves all Intune policies for the customer with the tenant ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778".

.EXAMPLE
Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UseReportDB
This example retrieves the cached Intune policy list for the customer tenant from the report database.

.EXAMPLE
Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -PolicyID "policy123" -Urlname "ConfigurationPolicies" -IncludeSettingDefinitions
This example retrieves the settings catalog policy "policy123" together with its setting definitions.

.EXAMPLE
Get-CIPPIntunePolicy -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -DefinitionIds "0c7a9b4e-1f2d-4a8b-9c3e-5d6f7a8b9c0d", "1d8b0c5f-2e3a-4b9c-8d4f-6e7a8b9c0d1e"
This example looks up two group policy definitions by ID.

#>
Function Get-CIPPIntunePolicy {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [string]$PolicyID,
        [Parameter(Mandatory = $false)]
        [string]$Urlname,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false)]
        [string[]]$DefinitionIds,
        [Parameter(Mandatory = $false)]
        [switch]$IncludeSettingDefinitions
    )

    Write-Verbose "Getting Intune policies for customer: $CustomerTenantID"

    # Validation to ensure both $PolicyID and $urlname are supplied together
    if ($PolicyID -and $UseReportDB) {
        throw 'Parameter combination is not valid. -UseReportDB returns the cached policy list and cannot be combined with -PolicyID.'
    }
    if ($DefinitionIds) {
        if ($PolicyID -or $urlname) {
            throw 'Parameter combination is not valid. -DefinitionIds is its own lookup and cannot be combined with -PolicyID or -Urlname.'
        }
        $urlname = 'GroupPolicyDefinitions'
    } elseif (($PolicyID -and -not $urlname) -or (-not $PolicyID -and $urlname)) {
        throw 'You must supply both -PolicyID and -Urlname parameters together or not at all.'
    }
    
    # Define the endpoint and parameters
    $endpoint = '/api/listintunepolicy'
    $params = @{
        tenantFilter = $CustomerTenantID
        URLName      = $urlname
        id           = $PolicyID
        UseReportDB  = $UseReportDB.IsPresent
    }
    if ($DefinitionIds) { $params.DefinitionIds = $DefinitionIds -join ',' }
    if ($IncludeSettingDefinitions.IsPresent) { $params.IncludeSettingDefinitions = 'true' }

    # Use the Invoke-CIPPRequest function to make the request
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}