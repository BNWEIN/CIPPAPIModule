<#
.SYNOPSIS
    Sets the status of a Microsoft security alert.
.DESCRIPTION
    Updates the status of a Microsoft Graph security alert (alerts_v2) via the CIPP API endpoint ExecSetSecurityAlert.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER AlertID
    The alert id, as listed by Get-CIPPAlertsList.
.PARAMETER Status
    The new alert status: new, inProgress or resolved.
.EXAMPLE
    Set-CIPPSecurityAlert -CustomerTenantID 'contoso.onmicrosoft.com' -AlertID 'da637551227677560813_-961444813' -Status 'resolved'
#>
function Set-CIPPSecurityAlert {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$AlertID,

        [Parameter(Mandatory = $true)]
        [ValidateSet('new', 'inProgress', 'resolved', IgnoreCase = $false)]
        [string]$Status
    )

    Write-Verbose "Setting alert $AlertID to $Status in tenant $CustomerTenantID"

    $endpoint = '/api/ExecSetSecurityAlert'
    $body = @{
        tenantFilter = $CustomerTenantID
        GUID         = $AlertID
        Status       = $Status
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
