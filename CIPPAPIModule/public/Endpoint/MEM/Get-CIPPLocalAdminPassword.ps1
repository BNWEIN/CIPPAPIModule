<#
.SYNOPSIS
Retrieves the local admin password for a specified computer.

.DESCRIPTION
The Get-CIPPLocalAdminPassword function retrieves the local admin password for a specified computer in the CIPP project. It makes a REST API request to the CIPP API endpoint to fetch the password.

.PARAMETER CustomerTenantID
The ID of the customer tenant.

.PARAMETER guid
The GUID of the computer for which to retrieve the local admin password: the Entra device ID for Windows, the Intune managed device ID for macOS.

.PARAMETER Platform
The device platform: Windows or macOS. Defaults to Windows server-side.

.EXAMPLE
Get-CIPPLocalAdminPassword -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -guid "abcdefg"
This example retrieves the local admin password for the computer with the specified GUID in the CIPP project.

.EXAMPLE
Get-CIPPLocalAdminPassword -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -guid "01234567-89ab-cdef-0123-456789abcdef" -Platform macOS
This example retrieves the macOS LAPS password for the Intune managed device with the specified ID.

.INPUTS
None.

.OUTPUTS
None.

.NOTES
Author: Your Name
Date:   Current Date

.LINK
https://cipp-project.com/documentation/get-cipplocaladminpassword

#>
Function Get-CIPPLocalAdminPassword {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [guid]$GUID,
        [Parameter(Mandatory = $false)]
        [ValidateSet('Windows', 'macOS')]
        [string]$Platform
    )

    Write-Verbose "Getting local admin password for computer: $GUID"
    
    # Define the endpoint and parameters
    $endpoint = '/api/ExecGetLocalAdminPassword'
    $Body = @{
        tenantFilter = $CustomerTenantID
        GUID         = $GUID
    }
    if ($PSBoundParameters.ContainsKey('Platform')) { $Body.Platform = $Platform }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Method POST -Body $Body
}