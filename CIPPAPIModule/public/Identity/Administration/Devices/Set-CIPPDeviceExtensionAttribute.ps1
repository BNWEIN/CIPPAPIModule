<#
.SYNOPSIS
    Sets or clears one extension attribute on an Entra device.
.DESCRIPTION
    Patches extensionAttributes.extensionAttribute<N> on the device, via the CIPP API endpoint
    /api/ExecSetDeviceExtensionAttribute. An empty or omitted -Value clears the attribute.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER DeviceID
    The Entra device object id.
.PARAMETER Attribute
    Extension attribute number, 1 to 15.
.PARAMETER Value
    New value. Empty or omitted clears the attribute.
.EXAMPLE
    Set-CIPPDeviceExtensionAttribute -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Attribute 1 -Value 'Kiosk'
.EXAMPLE
    Set-CIPPDeviceExtensionAttribute -CustomerTenantID 'contoso.onmicrosoft.com' -DeviceID '3f2d8a51-1c0b-4f5e-9a37-0e7c1d2b6a90' -Attribute 1
#>
function Set-CIPPDeviceExtensionAttribute {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$DeviceID,

        [Parameter(Mandatory = $true)]
        [ValidatePattern('^([1-9]|1[0-5])$')]
        [string]$Attribute,

        [Parameter(Mandatory = $false)]
        [string]$Value
    )

    Write-Verbose "Setting extensionAttribute$Attribute on device $DeviceID in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetDeviceExtensionAttribute'
    $body = @{
        tenantFilter = $CustomerTenantID
        ID           = $DeviceID
        Attribute    = $Attribute
        Value        = $Value
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
