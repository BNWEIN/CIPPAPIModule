<#
.SYNOPSIS
    Enables or disables a Safe Attachments rule.
.DESCRIPTION
    Enables or disables a Safe Attachments rule (Enable-SafeAttachmentRule / Disable-SafeAttachmentRule) via the CIPP API endpoint /api/EditSafeAttachmentsFilter.
.PARAMETER CustomerTenantID
    The tenant to operate on (domain or GUID).
.PARAMETER RuleName
    Name of the Safe Attachments rule.
.PARAMETER State
    Enable or Disable.
.EXAMPLE
    Set-CIPPSafeAttachmentFilter -CustomerTenantID 'contoso.onmicrosoft.com' -RuleName 'Safe Attachments rule' -State Enable
#>
function Set-CIPPSafeAttachmentFilter {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,

        [Parameter(Mandatory = $true)]
        [string]$RuleName,

        [Parameter(Mandatory = $true)]
        [ValidateSet('Enable', 'Disable')]
        [string]$State
    )

    Write-Verbose "Setting Safe Attachments rule $RuleName to $State in tenant $CustomerTenantID"

    $endpoint = '/api/EditSafeAttachmentsFilter'
    $body = @{
        tenantFilter = $CustomerTenantID
        RuleName     = $RuleName
        State        = $State
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method POST
}
