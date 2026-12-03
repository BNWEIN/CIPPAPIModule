<#
.SYNOPSIS
    Performs a BEC (Business Email Compromise) check for a user.

.DESCRIPTION
    The Get-CIPPBECCheck function queues a new BEC investigation for a user (POST to /api/ExecBECCheck),
    then polls the run by its GUID every 10 seconds until it finishes and returns the results.

.PARAMETER CustomerTenantID
    The ID of the customer's tenant.

.PARAMETER UserID
    The object ID of the user to investigate.

.PARAMETER UserName
    The user's UPN, stored on the run and used by the collectors.

.PARAMETER WindowDays
    Days of history the run covers, ending now (1-30). Defaults server-side to 7 days, or 30 when the user holds Entra ID P1/P2.

.EXAMPLE
    Get-CIPPBECCheck -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserName "john.doe@contoso.com"
    This example runs a BEC check for the user with the specified CustomerTenantID, UserID, and UserName.

.EXAMPLE
    Get-CIPPBECCheck -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UserID "281ceb6e-3d12-4a7f-b571-3c4f35ad85bc" -UserName "john.doe@contoso.com" -WindowDays 14
    This example runs a BEC check covering the last 14 days.

#>

function Get-CIPPBECCheck {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$UserID,
        [Parameter(Mandatory = $true)]
        [string]$UserName,
        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 30)]
        [int]$WindowDays
    )

    Write-Verbose "Running BEC Check for $Username"

    $endpoint = '/api/execbeccheck'
    $body = @{
        tenantFilter = $CustomerTenantID
        userid       = $UserID
        userName     = $UserName
    }
    if ($PSBoundParameters.ContainsKey('WindowDays')) { $body.windowDays = $WindowDays }

    $initialResponse = Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
    $GUID = $initialResponse.guid

    Write-Verbose "BEC Check queued. GUID returned: $GUID"
    $params = @{
        tenantFilter = $CustomerTenantID
        GUID         = $GUID
    }

    do {
        Start-Sleep -Seconds 10
        $response = Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params

        if ($response.waiting -eq 'True') {
            Write-Verbose 'BEC Check Still Running.'
        } else {
            Write-Verbose 'BEC Check complete'
            return $response
        }
    } while ($response.waiting -eq 'True')
}
