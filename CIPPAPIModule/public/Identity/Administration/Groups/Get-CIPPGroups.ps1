<#
.SYNOPSIS
    Retrieves information about CIPP groups.

.DESCRIPTION
    The Get-CIPPGroups function retrieves information about CIPP groups based on the provided parameters. It can retrieve all groups for a specific tenant, group details for a specific group, group members for a specific group, or group owners for a specific group.

.PARAMETER CustomerTenantID
    Specifies the ID of the customer tenant for which to retrieve the groups.

.PARAMETER GroupID
    Specifies the ID of the group for which to retrieve the information. If not provided, all groups for the specified tenant will be retrieved.

.PARAMETER Members
    Switch parameter. If specified, retrieves the members of the specified group.

.PARAMETER Owners
    Switch parameter. If specified, retrieves the owners of the specified group.

.PARAMETER UseReportDB
    When specified, retrieves the groups list from the CIPP report database cache instead of live Microsoft Graph data. Only applies to the list view (when no -GroupID, -Members, or -Owners is supplied). Use 'AllTenants' with this switch for cached cross-tenant data.

.PARAMETER GroupType
    The type of the group named by -GroupID. Used to pick the owners lookup (Exchange for Distribution List and Mail-Enabled Security) and to add the Exchange settings (allowExternal, sendCopies, emailAddresses) to the group details. It does not filter the group list.

.PARAMETER SendPermissions
    Switch parameter. With -GroupID and a mail-enabled -GroupType, also returns who holds Send As and Send on Behalf on the group.

.PARAMETER ExpandMembers
    Switch parameter. List view only: expands each group's members inline (adds membersCsv). Takes precedence over -ExpandOwners.

.PARAMETER ExpandOwners
    Switch parameter. List view only: expands each group's owners inline (adds hasOwner). Ignored when -ExpandMembers is also set.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778"
    Retrieves all groups for the specified customer tenant.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -UseReportDB
    Retrieves the cached groups list for the specified customer tenant from the report database.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg"
    Retrieves the details of the specified group.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -Members
    Retrieves the members of the specified group.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -Owners
    Retrieves the owners of the specified group.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -GroupID "abcdefg" -GroupType "Distribution List" -Owners -SendPermissions
    Retrieves the details and owners of the specified distribution list, including its Send As and Send on Behalf holders.

.EXAMPLE
    Get-CIPPGroups -CustomerTenantID "7ced1621-b8f7-4231-868c-bc6b1a2f1778" -ExpandMembers
    Retrieves all groups with each group's members expanded inline.
#>
function Get-CIPPGroups {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$CustomerTenantID,
        [Parameter(Mandatory = $false)]
        [guid]$GroupID,
        [Parameter(Mandatory = $false)]
        [switch]$Members,
        [Parameter(Mandatory = $false)]
        [switch]$Owners,
        [Parameter(Mandatory = $false)]
        [switch]$UseReportDB,
        [Parameter(Mandatory = $false)]
        [ValidateSet('Microsoft 365', 'Distribution List', 'Mail-Enabled Security', 'Security')]
        [string]$GroupType,
        [Parameter(Mandatory = $false)]
        [switch]$SendPermissions,
        [Parameter(Mandatory = $false)]
        [switch]$ExpandMembers,
        [Parameter(Mandatory = $false)]
        [switch]$ExpandOwners
    )

    # Validate parameters
    if (-not $GroupID -and ($Members.IsPresent -or $Owners.IsPresent -or $GroupType -or $SendPermissions.IsPresent)) {
        throw 'Parameter combination is not valid. Please provide a GroupID when using Members, Owners, GroupType or SendPermissions.'
    } elseif ($SendPermissions.IsPresent -and $GroupType -notin 'Microsoft 365', 'Distribution List', 'Mail-Enabled Security') {
        throw 'Parameter combination is not valid. -SendPermissions needs a mail-enabled -GroupType (Microsoft 365, Distribution List or Mail-Enabled Security).'
    } elseif (-not $GroupID) {
        Write-Verbose "Getting all Groups for tenant $CustomerTenantID"
    } elseif ($Members.IsPresent -eq $false -and $Owners.IsPresent -eq $false) {
        Write-Verbose "Getting Group Details for Group $GroupID"
    } elseif ($Members.IsPresent -and $Owners.IsPresent -eq $false) {
        Write-Verbose "Getting Group Members for Group $GroupID"
    } elseif ($Members.IsPresent -eq $false -and $Owners.IsPresent) {
        Write-Verbose "Getting Group Owners for Group $GroupID"
    } elseif ($Members.IsPresent -and $Owners.IsPresent) {
        Write-Verbose "Getting Group Members and Owners for Group $GroupID"
    }

    $Endpoint = '/api/ListGroups'
    $Params = @{
        tenantFilter = $CustomerTenantID
        GroupID      = $GroupID
        members      = $Members.IsPresent ? $true : $null
        owners       = $Owners.IsPresent ? $true : $null
        UseReportDB  = $UseReportDB.IsPresent
    }
    if ($PSBoundParameters.ContainsKey('GroupType')) { $Params.groupType = $GroupType }
    if ($SendPermissions.IsPresent) { $Params.sendPermissions = $true }
    if ($ExpandMembers.IsPresent) { $Params.expandMembers = $true }
    if ($ExpandOwners.IsPresent) { $Params.expandOwners = $true }

    Invoke-CIPPRestMethod -Endpoint $Endpoint -Params $Params
}
