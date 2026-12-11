<#
.SYNOPSIS
    Sets the resolution state of a Secure Score control.
.DESCRIPTION
    Marks a Microsoft Secure Score control as resolved by a third party, ignored (risk accepted) or default
    via the CIPP API endpoint /api/ExecUpdateSecureScore. Defender controls (scid_*) are refused by the backend.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER ControlName
    Name of the Secure Score control profile to update, for example AdminMFAV2.
.PARAMETER ResolutionType
    ThirdParty (mark as completed, receive points), Ignored (risk accepted, no points) or Default (points only
    if Microsoft detects the control as completed).
.PARAMETER Reason
    Reason for the change, stored as the comment on the control state update.
.PARAMETER VendorInformation
    The control's vendorInformation value as returned with the control profile. Optional.
.EXAMPLE
    Set-CIPPSecureScoreControl -CustomerTenantID 'contoso.onmicrosoft.com' -ControlName 'AdminMFAV2' -ResolutionType ThirdParty -Reason 'MFA enforced by third-party IdP'
#>
function Set-CIPPSecureScoreControl {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$ControlName,

        [Parameter(Mandatory = $true)]
        [ValidateSet('ThirdParty', 'Ignored', 'Default')]
        [string]$ResolutionType,

        [Parameter(Mandatory = $true)]
        [string]$Reason,

        [Parameter(Mandatory = $false)]
        [object]$VendorInformation
    )

    Write-Verbose "Setting Secure Score control $ControlName to $ResolutionType in tenant $CustomerTenantID"

    $endpoint = '/api/ExecUpdateSecureScore'
    $body = @{
        TenantFilter   = $CustomerTenantID
        ControlName    = $ControlName
        # The backend reads resolutionType.value only
        resolutionType = @{ value = $ResolutionType }
        reason         = $Reason
    }
    if ($PSBoundParameters.ContainsKey('VendorInformation')) { $body.vendorInformation = $VendorInformation }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
