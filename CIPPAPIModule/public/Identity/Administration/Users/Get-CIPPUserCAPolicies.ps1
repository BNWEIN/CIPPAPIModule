<#
.SYNOPSIS
Retrieves the Conditional Access (CA) policies for a specific user in a customer's tenant.

.DESCRIPTION
The Get-CIPPUserCAPolicies function runs a Conditional Access "What If" evaluation for a user through the CIPP API endpoint "/api/ExecCACheck" and returns the evaluated policies. No sign-in occurs and no policy is changed. The evaluation uses a sign-in to Office 365 Exchange Online with no extra conditions.

.PARAMETER CustomerTenantID
The ID of the customer's tenant.

.PARAMETER UserID
The object ID of the user for whom the CA policies are to be evaluated.

.EXAMPLE
Get-CIPPUserCAPolicies -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc"
This example evaluates the CA policies for the user with the ID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" in the customer's tenant with the ID "7ced1621-b8f7-4231-868c-bc6b1a2f1778". The policies are in the Results.value property of the response.

#>

function Get-CIPPUserCAPolicies {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$UserID
    )
    
    Write-Verbose "Getting user CA Policies $CustomerTenantID"
    
    $endpoint = '/api/ExecCACheck'
    $body = @{
        tenantFilter = $CustomerTenantID
        userID       = $UserID
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
