<#
.SYNOPSIS
Unassigns a Teams phone number from a user or resource account.

.DESCRIPTION
The Remove-CIPPTeamsVoicePhoneNumberAssignment function unassigns a phone number in the specified customer tenant through the Teams administration Graph API, via the CIPP API endpoint /api/ExecRemoveTeamsVoicePhoneNumberAssignment. The unassignment is asynchronous.

.PARAMETER CustomerTenantID
The tenant the phone number belongs to (domain or GUID). This parameter is mandatory.

.PARAMETER PhoneNumber
The phone number to unassign, as listed by Get-CIPPTeamsVoice. This parameter is mandatory.

.PARAMETER PhoneNumberType
The number type, e.g. DirectRouting, CallingPlan or OperatorConnect (as listed by Get-CIPPTeamsVoice). Other values are passed to Graph unchanged. This parameter is mandatory.

.PARAMETER AssignedTo
The user or resource account the number is assigned to. Only used in the result message and log.

.EXAMPLE
Remove-CIPPTeamsVoicePhoneNumberAssignment -CustomerTenantID "contoso.onmicrosoft.com" -PhoneNumber "+4512345678" -PhoneNumberType "CallingPlan" -AssignedTo "user@contoso.com"

Unassigns +4512345678 from user@contoso.com.
#>
function Remove-CIPPTeamsVoicePhoneNumberAssignment {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $true)]
        [string]$PhoneNumber,
        [Parameter(Mandatory = $true)]
        [string]$PhoneNumberType,
        [Parameter(Mandatory = $false)]
        [string]$AssignedTo
    )

    Write-Verbose "Unassigning phone number $PhoneNumber in tenant $CustomerTenantID"
    $endpoint = '/api/ExecRemoveTeamsVoicePhoneNumberAssignment'
    $body = @{
        tenantFilter    = $CustomerTenantID
        PhoneNumber     = $PhoneNumber
        PhoneNumberType = $PhoneNumberType
        AssignedTo      = $AssignedTo
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Body $body -Method 'POST'
}
