<#
.SYNOPSIS
Sets the CIPP MEM policy for a customer.

.DESCRIPTION
The Set-CIPPMEMPolicy function is used to set the CIPP (Customer Identity and Protection Platform) MEM (Mobile Endpoint Management) policy for a customer. It allows you to specify the customer tenant ID, policy ID, display name, description, and assignment type. Policies with custom scope tags are refused, because the API would remove those tags.

.PARAMETER CustomerTenantID
The unique identifier of the customer tenant.

.PARAMETER ID
The unique identifier of the administrative template (ADMX) policy.

.PARAMETER DisplayName
The new display name of the policy. The current name is kept if this is not specified.

.PARAMETER Description
The new description of the policy. The current description is kept if this is not specified.

.PARAMETER AssignTo
The assignment type for the policy. Valid values are "allLicensedUsers", "AllDevices", and "AllDevicesAndUsers". Replaces the current assignments, which are left alone if this is not specified.

.EXAMPLE
Set-CIPPMEMPolicy -CustomerTenantID "12345678-1234-1234-1234-1234567890ab" -ID "Policy001" -DisplayName "Policy 1" -Description "This is policy 1" -AssignTo "AllDevices"

This example sets the CIPP MEM policy for a customer with the specified parameters.

#>
function Set-CIPPMEMPolicy {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$ID,
        [Parameter(Mandatory = $false)]
        [string]$DisplayName,
        [Parameter(Mandatory = $false)]
        [string]$Description,
        [ValidateSet('allLicensedUsers', 'AllDevices', 'AllDevicesAndUsers')]
        [string]$AssignTo
    )

    Write-Verbose "Getting app consent requests for customer: $CustomerTenantID"
    $Endpoint = '/api/editpolicy'

    # The API overwrites the name, the description and the scope tags on every call, and does not escape the texts.
    # Read the current policy first, past the response cache, so nothing is changed that was not asked for.
    $params = @{
        tenantFilter        = $CustomerTenantID
        URLName             = 'GroupPolicyConfigurations'
        id                  = $ID
        InvalidateCIPPCache = 'true'
    }
    $policy = Invoke-CIPPRestMethod -Endpoint '/api/listintunepolicy' -Params $params
    if (-not $policy.id) {
        throw "Policy with ID $ID not found in tenant $CustomerTenantID."
    }
    if ($policy.roleScopeTagIds -ne '0') {
        throw "Policy $($policy.displayName) has custom scope tags, which the API would remove. Edit it in Intune instead."
    }
    if (-not $PSBoundParameters.ContainsKey('DisplayName')) { $DisplayName = $policy.displayName }
    if (-not $PSBoundParameters.ContainsKey('Description')) { $Description = $policy.description }
    if ("$DisplayName$Description" -match '["\\\x00-\x1f]') {
        throw 'The display name or description contains a double quote, backslash or line break, which the API cannot save.'
    }

    $body = @{
        tenantid    = $CustomerTenantID
        groupid     = $ID
        displayname = $DisplayName
        description = $Description
    }
    if ($AssignTo) {
        # The API puts this value into Graph's type name (allDevicesAssignmentTarget), and ValidateSet accepts any casing
        $body.Assignto = [string]('allLicensedUsers', 'allDevices', 'allDevicesAndUsers' -eq $AssignTo)
    }

    Invoke-CIPPRestMethod -Endpoint $Endpoint -Body $body -Method 'POST'

}