## What is this?

This is the code for a [PowerShell](https://microsoft.com/powershell) module for [CIPP](https://cipp.app/). It is a work in progress, and only has about 350 out of the about 600 API Endpoints built in. However, more will follow and it does have a generic 'Invoke-CIPPRestMethod' available so you can make any API call you want. See advanced usage examples below.

The module is written for [PowerShell 7](https://docs.microsoft.com/en-us/powershell/scripting/whats-new/what-s-new-in-powershell-71?view=powershell-7.1).

## What does it do?

CIPPAPIModule provides a PowerShell wrapper around the CIPP API. The module handles all the authentication for you. All you need to do is supply your CIPP API Details using the 'Set-CIPPAPIDetails' command.

## Installing

This module is published to the PowerShell Gallery and can be installed from within PowerShell with `Install-Module`

```powershell
Install-Module -Name CIPPAPIModule
```

## Updating

This module is updated regularly. Remember to always check for the latest version from within PowerShell with `Update-Module`

```powershell
Update-Module -Name CIPPAPIModule
```

## Getting Started

The first and probably most important requirement for this module is getting it connected to your CIPP API.

### Connecting the PowerShell module to the API

1. Set API Connection details

```powershell
Set-CIPPAPIDetails -CIPPClientID "YourClientIDGoesHere" -CIPPClientSecret "YourClientSecretGoesHere" -CIPPAPIUrl "https://your.cipp.apiurl" -TenantID "YourTenantID"
```

Developing against a local CIPP dev stack? It needs no credentials:

```powershell
Set-CIPPAPIDetails -LocalDev   # http://localhost:5196, override with -CIPPAPIUrl
```

2. Test your first call to the API

```powershell
Test-CIPPApiConnection
```

## Advanced Usage Examples

Below are some examples for some generic requests

```powershell
Invoke-CIPPRestMethod -Endpoint '/api/Listusers' -Method 'GET' -Params @{ 'tenantfilter' = '11c11ab1-527a-1d29-l92e-76413h012s76' }
```

This example sends a GET request to the '/api/Listusers' endpoint with a query parameter 'tenantfilter' set to '11c11ab1-527a-1d29-l92e-76413h012s76'.

```powershell
Invoke-CIPPRestMethod -Endpoint '/api/ListMailboxPermissions' -Params @{ 'tenantfilter' = 'M365x72601982.onmicrosoft.com', 'userid' = '11c11ab1-527a-1d29-l92e-76413h012s76'}
```

This example sends a GET request to the '/api/ListMailboxPermissions' endpoint with a query parameter 'tenantfilter' set to 'M365x72601982.onmicrosoft.com' and 'userid' set to '11c11ab1-527a-1d29-l92e-76413h012s76'

```powershell
Invoke-CIPPRestMethod -Endpoint '/api/adduser' -method 'POST' -Body @{ 'tenantID' = '11c11ab1-527a-1d29-l92e-76413h012s76';'DisplayName' = 'Test User';'UserName' = 'testuser';'AutoPassword' = $true;'FirstName' = 'Test';'LastName' = 'User';'Domain' = 'M365x72601982.onmicrosoft.com';'CopyFrom' = "" }
```

This example sends a POST request to the '/api/adduser' endpoint with a Body 'tenantID' set to '11c11ab1-527a-1d29-l92e-76413h012s76' and 'DisplayName' set to 'Test User', 'UserName' set to 'testuser', 'AutoPassword' set to $true, 'FirstName' set to 'Test', 'LastName' set to 'User', 'Domain' set to 'M365x72601982.onmicrosoft.com'

## Example Scripts

Some example scripts can be found Below:

- [Get-AllTenants-Licenses.ps1](./Example%20Scripts/Get-AllTenants-Licenses.ps1)
- [Get-AllTenants-SharedMailboxesEnabledAccount.ps1](./Example%20Scripts/Get-AllTenants-SharedMailboxesEnabledAccount.ps1)
- [Get-AllTenants-SoftDeletedMailboxes.ps1](./Example%20Scripts/Get-AllTenants-SoftDeletedMailboxes.ps1)
- [Get-AllTenants-LicensedUsers.ps1](./Example%20Scripts/Get-AllTenants-LicensedUsers.ps1)

## Assigning Yourself an Issue

If you want to help by fixing a bug or implementing a feature request from an open issue, you can assign yourself the issue by creating a comment that says `I would like to work on this please!`.
You must enter that text exactly, otherwise the assignment does not trigger.

# Cmdlet Help

## CIPP

- Core
  - [Get-CIPPAccessCheck](./Docs/Get-CIPPAccessCheck.md)
  - [Get-CIPPAdminPortalLicenses](./Docs/Get-CIPPAdminPortalLicenses.md)
  - [Get-CIPPAlertResults](./Docs/Get-CIPPAlertResults.md)
  - [Get-CIPPApplicationQueue](./Docs/Get-CIPPApplicationQueue.md)
  - [Get-CIPPAuditLogSearches](./Docs/Get-CIPPAuditLogSearches.md)
  - [Get-CIPPAvailableTests](./Docs/Get-CIPPAvailableTests.md)
  - [Get-CIPPBackup](./Docs/Get-CIPPBackup.md)
  - [Get-CIPPCheckExternalAlerts](./Docs/Get-CIPPCheckExternalAlerts.md)
  - [Get-CIPPCommunityRepos](./Docs/Get-CIPPCommunityRepos.md)
  - [Get-CIPPConditionalAccessPolicyChanges](./Docs/Get-CIPPConditionalAccessPolicyChanges.md)
  - [Get-CIPPConnectionFilterTemplates](./Docs/Get-CIPPConnectionFilterTemplates.md)
  - [Get-CIPPCustomDataMappings](./Docs/Get-CIPPCustomDataMappings.md)
  - [Get-CIPPCustomRole](./Docs/Get-CIPPCustomRole.md)
  - [Get-CIPPDBCache](./Docs/Get-CIPPDBCache.md)
  - [Get-CIPPDiagnosticsPresets](./Docs/Get-CIPPDiagnosticsPresets.md)
  - [Get-CIPPDirectoryObjects](./Docs/Get-CIPPDirectoryObjects.md)
  - [Get-CIPPExecAPIPermissionsList](./Docs/Get-CIPPExecAPIPermissionsList.md)
  - [Get-CIPPExoRequest](./Docs/Get-CIPPExoRequest.md)
  - [Get-CIPPExtensionCacheData](./Docs/Get-CIPPExtensionCacheData.md)
  - [Get-CIPPExtensionSync](./Docs/Get-CIPPExtensionSync.md)
  - [Get-CIPPFeatureFlags](./Docs/Get-CIPPFeatureFlags.md)
  - [Get-CIPPFunctionParameters](./Docs/Get-CIPPFunctionParameters.md)
  - [Get-CIPPGDAPAccessAssignments](./Docs/Get-CIPPGDAPAccessAssignments.md)
  - [Get-CIPPGitHubReleaseNotes](./Docs/Get-CIPPGitHubReleaseNotes.md)
  - [Get-CIPPGraphExplorerPresets](./Docs/Get-CIPPGraphExplorerPresets.md)
  - [Get-CIPPKnownIPDB](./Docs/Get-CIPPKnownIPDB.md)
  - [Get-CIPPLogs](./Docs/Get-CIPPLogs.md)
  - [Get-CIPPQueue](./Docs/Get-CIPPQueue.md)
  - [Get-CIPPSnoozedAlerts](./Docs/Get-CIPPSnoozedAlerts.md)
  - [Invoke-CIPPGraphBulkRequest](./Docs/Invoke-CIPPGraphBulkRequest.md)
  - [Remove-CIPPQueue](./Docs/Remove-CIPPQueue.md)
  - [Set-CIPPExecCPVPerms](./Docs/Set-CIPPExecCPVPerms.md)
  - [Test-CIPPApiConnection](./Docs/Test-CIPPApiConnection.md)
  - [Test-CIPPPublicPing](./Docs/Test-CIPPPublicPing.md)
- Scheduler
  - [Get-CIPPScheduledItemDetails](./Docs/Get-CIPPScheduledItemDetails.md)
  - [Get-CIPPScheduledTask](./Docs/Get-CIPPScheduledTask.md)
  - [Remove-CIPPScheduledItem](./Docs/Remove-CIPPScheduledItem.md)
- Security
  - [Get-CIPPTrustedIP](./Docs/Get-CIPPTrustedIP.md)
- Settings
  - [Get-CIPPCIPPUsers](./Docs/Get-CIPPCIPPUsers.md)
  - [Get-CIPPContainerLogs](./Docs/Get-CIPPContainerLogs.md)
  - [Get-CIPPCustomVariableCatalog](./Docs/Get-CIPPCustomVariableCatalog.md)
  - [Get-CIPPExcludedLicenses](./Docs/Get-CIPPExcludedLicenses.md)
  - [Get-CIPPExcludedTenants](./Docs/Get-CIPPExcludedTenants.md)
  - [Get-CIPPNotificationConfig](./Docs/Get-CIPPNotificationConfig.md)
  - [Get-CIPPTenantGroups](./Docs/Get-CIPPTenantGroups.md)
  - [Get-CIPPVersion](./Docs/Get-CIPPVersion.md)
  - [Get-CIPPWorkerHealth](./Docs/Get-CIPPWorkerHealth.md)
  - [Set-CIPPExcludeLicense](./Docs/Set-CIPPExcludeLicense.md)
  - [Set-CIPPExcludeTenant](./Docs/Set-CIPPExcludeTenant.md)
  - [Set-CIPPPasswordSettings](./Docs/Set-CIPPPasswordSettings.md)
  - [Set-CIPPTenantGroup](./Docs/Set-CIPPTenantGroup.md)
- Tools
  - [Get-CIPPGeneratedReports](./Docs/Get-CIPPGeneratedReports.md)
  - [Get-CIPPReportBuilderTemplates](./Docs/Get-CIPPReportBuilderTemplates.md)
- Webhooks
  - [Get-CIPPPendingWebhooks](./Docs/Get-CIPPPendingWebhooks.md)
- Custom-Scripts
  - [Get-CIPPCustomScripts](./Docs/Get-CIPPCustomScripts.md)

## Email

- Administration
  - [Add-CIPPContact](./Docs/Add-CIPPContact.md)
  - [Add-CIPPExchConnector](./Docs/Add-CIPPExchConnector.md)
  - [Add-CIPPExchTransportRule](./Docs/Add-CIPPExchTransportRule.md)
  - [Add-CIPPRoomMailbox](./Docs/Add-CIPPRoomMailbox.md)
  - [Add-CIPPSharedMailbox](./Docs/Add-CIPPSharedMailbox.md)
  - [Convert-CIPPMailbox](./Docs/Convert-CIPPMailbox.md)
  - [Get-CIPPCalendarPerms](./Docs/Get-CIPPCalendarPerms.md)
  - [Get-CIPPContactPermissions](./Docs/Get-CIPPContactPermissions.md)
  - [Get-CIPPContacts](./Docs/Get-CIPPContacts.md)
  - [Get-CIPPContactTemplates](./Docs/Get-CIPPContactTemplates.md)
  - [Get-CIPPExchangeTransportRuleTemplates](./Docs/Get-CIPPExchangeTransportRuleTemplates.md)
  - [Get-CIPPHVEAccounts](./Docs/Get-CIPPHVEAccounts.md)
  - [Get-CIPPMailboxes](./Docs/Get-CIPPMailboxes.md)
  - [Get-CIPPMailboxMobileDevices](./Docs/Get-CIPPMailboxMobileDevices.md)
  - [Get-CIPPMailboxPermissions](./Docs/Get-CIPPMailboxPermissions.md)
  - [Get-CIPPMailboxRules](./Docs/Get-CIPPMailboxRules.md)
  - [Get-CIPPMailQuarantine](./Docs/Get-CIPPMailQuarantine.md)
  - [Get-CIPPOutOfOffice](./Docs/Get-CIPPOutOfOffice.md)
  - [Get-CIPPRestrictedUsers](./Docs/Get-CIPPRestrictedUsers.md)
  - [Get-CIPPUserMailboxDetails](./Docs/Get-CIPPUserMailboxDetails.md)
  - [Get-CIPPUserMailboxRules](./Docs/Get-CIPPUserMailboxRules.md)
  - [Remove-CIPPContact](./Docs/Remove-CIPPContact.md)
  - [Remove-CIPPContactTemplates](./Docs/Remove-CIPPContactTemplates.md)
  - [Remove-CIPPRestrictedUser](./Docs/Remove-CIPPRestrictedUser.md)
  - [Set-CIPPCalendarPermissions](./Docs/Set-CIPPCalendarPermissions.md)
  - [Set-CIPPContact](./Docs/Set-CIPPContact.md)
  - [Set-CIPPCopyToSent](./Docs/Set-CIPPCopyToSent.md)
  - [Set-CIPPEnableArchive](./Docs/Set-CIPPEnableArchive.md)
  - [Set-CIPPHideFromGAL](./Docs/Set-CIPPHideFromGAL.md)
  - [Set-CIPPLitigationHold](./Docs/Set-CIPPLitigationHold.md)
  - [Set-CIPPMailboxEmailSize](./Docs/Set-CIPPMailboxEmailSize.md)
  - [Set-CIPPMailboxForwarding](./Docs/Set-CIPPMailboxForwarding.md)
  - [Set-CIPPMailboxLocale](./Docs/Set-CIPPMailboxLocale.md)
  - [Set-CIPPMailboxMobileDevices](./Docs/Set-CIPPMailboxMobileDevices.md)
  - [Set-CIPPMailboxPermissions](./Docs/Set-CIPPMailboxPermissions.md)
  - [Set-CIPPMailboxQuota](./Docs/Set-CIPPMailboxQuota.md)
  - [Set-CIPPOOO](./Docs/Set-CIPPOOO.md)
  - [Set-CIPPQuarantineManagement](./Docs/Set-CIPPQuarantineManagement.md)
  - [Set-CIPPRecipientLimits](./Docs/Set-CIPPRecipientLimits.md)
  - [Set-CIPPRetentionHold](./Docs/Set-CIPPRetentionHold.md)
  - [Start-CIPPManagedFolderAssistant](./Docs/Start-CIPPManagedFolderAssistant.md)
- Reports
  - [Get-CIPPActiveSyncDevices](./Docs/Get-CIPPActiveSyncDevices.md)
  - [Get-CIPPEnabledSharedMailboxes](./Docs/Get-CIPPEnabledSharedMailboxes.md)
  - [Get-CIPPGlobalAddressList](./Docs/Get-CIPPGlobalAddressList.md)
  - [Get-CIPPMailboxCAS](./Docs/Get-CIPPMailboxCAS.md)
  - [Get-CIPPMailboxForwarding](./Docs/Get-CIPPMailboxForwarding.md)
  - [Get-CIPPMailboxStatistics](./Docs/Get-CIPPMailboxStatistics.md)
- Resources
  - [Add-CIPPEquipmentMailbox](./Docs/Add-CIPPEquipmentMailbox.md)
  - [Get-CIPPEquipment](./Docs/Get-CIPPEquipment.md)
  - [Get-CIPPRoomLists](./Docs/Get-CIPPRoomLists.md)
  - [Get-CIPPRooms](./Docs/Get-CIPPRooms.md)
- Spamfilter
  - [Add-CIPPTenantAllowBlockList](./Docs/Add-CIPPTenantAllowBlockList.md)
  - [Get-CIPPAntiPhishingFilter](./Docs/Get-CIPPAntiPhishingFilter.md)
  - [Get-CIPPConnectionFilter](./Docs/Get-CIPPConnectionFilter.md)
  - [Get-CIPPMailQuarantineMessage](./Docs/Get-CIPPMailQuarantineMessage.md)
  - [Get-CIPPMalwareFilter](./Docs/Get-CIPPMalwareFilter.md)
  - [Get-CIPPQuarantinePolicy](./Docs/Get-CIPPQuarantinePolicy.md)
  - [Get-CIPPSafeAttachmentFilter](./Docs/Get-CIPPSafeAttachmentFilter.md)
  - [Get-CIPPSpamFilter](./Docs/Get-CIPPSpamFilter.md)
  - [Get-CIPPSpamFilterTemplates](./Docs/Get-CIPPSpamFilterTemplates.md)
  - [Get-CIPPTenantAllowBlockList](./Docs/Get-CIPPTenantAllowBlockList.md)
  - [Get-CIPPTenantAllowBlockListTemplates](./Docs/Get-CIPPTenantAllowBlockListTemplates.md)
  - [Remove-CIPPQuarantinePolicy](./Docs/Remove-CIPPQuarantinePolicy.md)
  - [Set-CIPPSpamFilter](./Docs/Set-CIPPSpamFilter.md)
- Tools
  - [Get-CIPPMailboxRestores](./Docs/Get-CIPPMailboxRestores.md)
  - [Get-CIPPMessageTrace](./Docs/Get-CIPPMessageTrace.md)
- Transport
  - [Get-CIPPExchangeConnectors](./Docs/Get-CIPPExchangeConnectors.md)
  - [Get-CIPPExchangeConnectorTemplates](./Docs/Get-CIPPExchangeConnectorTemplates.md)
  - [Get-CIPPTransportRule](./Docs/Get-CIPPTransportRule.md)
  - [Remove-CIPPConnectionFilterTemplate](./Docs/Remove-CIPPConnectionFilterTemplate.md)
  - [Remove-CIPPExConnector](./Docs/Remove-CIPPExConnector.md)
  - [Remove-CIPPExConnectorTemplate](./Docs/Remove-CIPPExConnectorTemplate.md)
  - [Remove-CIPPSpamFilter](./Docs/Remove-CIPPSpamFilter.md)
  - [Remove-CIPPSpamFilterTemplate](./Docs/Remove-CIPPSpamFilterTemplate.md)
  - [Remove-CIPPTransportRule](./Docs/Remove-CIPPTransportRule.md)
  - [Remove-CIPPTransportRuleTemplate](./Docs/Remove-CIPPTransportRuleTemplate.md)
  - [Set-CIPPExchConnector](./Docs/Set-CIPPExchConnector.md)
  - [Set-CIPPTransportRule](./Docs/Set-CIPPTransportRule.md)

## Endpoint

- Applications
  - [Get-CIPPApps](./Docs/Get-CIPPApps.md)
  - [Get-CIPPAppsRepository](./Docs/Get-CIPPAppsRepository.md)
  - [Get-CIPPAppStatus](./Docs/Get-CIPPAppStatus.md)
  - [Get-CIPPAppTemplates](./Docs/Get-CIPPAppTemplates.md)
  - [Get-CIPPPotentialApps](./Docs/Get-CIPPPotentialApps.md)
  - [Remove-CIPPIntuneApp](./Docs/Remove-CIPPIntuneApp.md)
  - [Remove-CIPPQueuedApp](./Docs/Remove-CIPPQueuedApp.md)
  - [Sync-CIPPVPPTokens](./Docs/Sync-CIPPVPPTokens.md)
- Autopilot
  - [Add-CIPPAutopilotEnrollment](./Docs/Add-CIPPAutopilotEnrollment.md)
  - [Get-CIPPAPDevices](./Docs/Get-CIPPAPDevices.md)
  - [Get-CIPPAutoPilotConfig](./Docs/Get-CIPPAutoPilotConfig.md)
  - [Get-CIPPAutoPilotDevices](./Docs/Get-CIPPAutoPilotDevices.md)
  - [New-CIPPAutopilotConfig](./Docs/New-CIPPAutopilotConfig.md)
  - [Remove-CIPPAPDevice](./Docs/Remove-CIPPAPDevice.md)
  - [Remove-CIPPAutopilotConfig](./Docs/Remove-CIPPAutopilotConfig.md)
  - [Rename-CIPPAutopilotDevice](./Docs/Rename-CIPPAutopilotDevice.md)
  - [Set-CIPPAutopilotDeviceGroupTag](./Docs/Set-CIPPAutopilotDeviceGroupTag.md)
  - [Set-CIPPAutoPilotSync](./Docs/Set-CIPPAutoPilotSync.md)
- MEM
  - [Get-CIPPAndroidEnrollmentProfiles](./Docs/Get-CIPPAndroidEnrollmentProfiles.md)
  - [Get-CIPPAppleEnrollmentProfiles](./Docs/Get-CIPPAppleEnrollmentProfiles.md)
  - [Get-CIPPAppProtectionPolicies](./Docs/Get-CIPPAppProtectionPolicies.md)
  - [Get-CIPPAssignmentFilters](./Docs/Get-CIPPAssignmentFilters.md)
  - [Get-CIPPAssignmentFilterTemplates](./Docs/Get-CIPPAssignmentFilterTemplates.md)
  - [Get-CIPPCompliancePolicies](./Docs/Get-CIPPCompliancePolicies.md)
  - [Get-CIPPCVEManagement](./Docs/Get-CIPPCVEManagement.md)
  - [Get-CIPPDeviceDetails](./Docs/Get-CIPPDeviceDetails.md)
  - [Get-CIPPGetBitLockerKey](./Docs/Get-CIPPGetBitLockerKey.md)
  - [Get-CIPPIntuneIntents](./Docs/Get-CIPPIntuneIntents.md)
  - [Get-CIPPIntunePolicy](./Docs/Get-CIPPIntunePolicy.md)
  - [Get-CIPPIntuneReusableSettings](./Docs/Get-CIPPIntuneReusableSettings.md)
  - [Get-CIPPIntuneReusableSettingTemplates](./Docs/Get-CIPPIntuneReusableSettingTemplates.md)
  - [Get-CIPPIntuneScript](./Docs/Get-CIPPIntuneScript.md)
  - [Get-CIPPIntuneTemplates](./Docs/Get-CIPPIntuneTemplates.md)
  - [Get-CIPPLocalAdminPassword](./Docs/Get-CIPPLocalAdminPassword.md)
  - [New-CIPPIntunePolicyClone](./Docs/New-CIPPIntunePolicyClone.md)
  - [Remove-CIPPAssignmentFilterTemplate](./Docs/Remove-CIPPAssignmentFilterTemplate.md)
  - [Remove-CIPPIntuneScript](./Docs/Remove-CIPPIntuneScript.md)
  - [Remove-CIPPIntuneTemplate](./Docs/Remove-CIPPIntuneTemplate.md)
  - [Remove-CIPPMEMPolicy](./Docs/Remove-CIPPMEMPolicy.md)
  - [Set-CIPPDeviceAction](./Docs/Set-CIPPDeviceAction.md)
  - [Set-CIPPIntunePolicyAssignment](./Docs/Set-CIPPIntunePolicyAssignment.md)
  - [Set-CIPPIntunePolicyDetails](./Docs/Set-CIPPIntunePolicyDetails.md)
  - [Set-CIPPMEMPolicy](./Docs/Set-CIPPMEMPolicy.md)
  - [Sync-CIPPDEPTokens](./Docs/Sync-CIPPDEPTokens.md)
- Reports
  - [Get-CIPPDevices](./Docs/Get-CIPPDevices.md)

## Extensions

- HaloPSA
  - [Get-CIPPHaloClients](./Docs/Get-CIPPHaloClients.md)
  - [Set-CIPPExtensionMappingHaloPSA](./Docs/Set-CIPPExtensionMappingHaloPSA.md)
- NinjaOne
  - [Set-CIPPNinjaOneQueue](./Docs/Set-CIPPNinjaOneQueue.md)
- Settings
  - [Get-CIPPExtensionsConfig](./Docs/Get-CIPPExtensionsConfig.md)
- [Get-CIPPExtensionMapping](./Docs/Get-CIPPExtensionMapping.md)

## Identity

- Administration
  - [Get-CIPPRoles](./Docs/Get-CIPPRoles.md)
- Reports
  - [Get-CIPPBasicAuth](./Docs/Get-CIPPBasicAuth.md)
  - [Get-CIPPInactiveAccounts](./Docs/Get-CIPPInactiveAccounts.md)
  - [Get-CIPPMFAUsers](./Docs/Get-CIPPMFAUsers.md)
  - [Get-CIPPObjectHistory](./Docs/Get-CIPPObjectHistory.md)
  - [Get-CIPPSignIns](./Docs/Get-CIPPSignIns.md)
- Devices
  - [Get-CIPPDetectedAppDevices](./Docs/Get-CIPPDetectedAppDevices.md)
  - [Get-CIPPDetectedApps](./Docs/Get-CIPPDetectedApps.md)
  - [Remove-CIPPDevice](./Docs/Remove-CIPPDevice.md)
- Groups
  - [Get-CIPPGroups](./Docs/Get-CIPPGroups.md)
  - [Get-CIPPGroupSenderAuthentication](./Docs/Get-CIPPGroupSenderAuthentication.md)
  - [Get-CIPPGroupTemplates](./Docs/Get-CIPPGroupTemplates.md)
  - [Remove-CIPPGroup](./Docs/Remove-CIPPGroup.md)
  - [Remove-CIPPGroupTemplate](./Docs/Remove-CIPPGroupTemplate.md)
  - [Set-CIPPGroupDeliveryManagement](./Docs/Set-CIPPGroupDeliveryManagement.md)
  - [Set-CIPPGroupHideFromGAL](./Docs/Set-CIPPGroupHideFromGAL.md)
- Users
  - [Add-CIPPGuest](./Docs/Add-CIPPGuest.md)
  - [Add-CIPPUser](./Docs/Add-CIPPUser.md)
  - [Clear-CIPPImmutableID](./Docs/Clear-CIPPImmutableID.md)
  - [Clear-CIPPRiskyUser](./Docs/Clear-CIPPRiskyUser.md)
  - [Get-CIPPBECCheck](./Docs/Get-CIPPBECCheck.md)
  - [Get-CIPPDeletedItems](./Docs/Get-CIPPDeletedItems.md)
  - [Get-CIPPJITAdmin](./Docs/Get-CIPPJITAdmin.md)
  - [Get-CIPPJITAdminTemplates](./Docs/Get-CIPPJITAdminTemplates.md)
  - [Get-CIPPNewUserDefaults](./Docs/Get-CIPPNewUserDefaults.md)
  - [Get-CIPPPerUserMFA](./Docs/Get-CIPPPerUserMFA.md)
  - [Get-CIPPUniversalSearch](./Docs/Get-CIPPUniversalSearch.md)
  - [Get-CIPPUserCAPolicies](./Docs/Get-CIPPUserCAPolicies.md)
  - [Get-CIPPUserCounts](./Docs/Get-CIPPUserCounts.md)
  - [Get-CIPPUserDevices](./Docs/Get-CIPPUserDevices.md)
  - [Get-CIPPUserGroups](./Docs/Get-CIPPUserGroups.md)
  - [Get-CIPPUserPhoto](./Docs/Get-CIPPUserPhoto.md)
  - [Get-CIPPUsers](./Docs/Get-CIPPUsers.md)
  - [Get-CIPPUsersAndGroups](./Docs/Get-CIPPUsersAndGroups.md)
  - [Get-CIPPUserSignIns](./Docs/Get-CIPPUserSignIns.md)
  - [Get-CIPPUserTrustedBlockedSenders](./Docs/Get-CIPPUserTrustedBlockedSenders.md)
  - [Initialize-CIPPUserOneDrive](./Docs/Initialize-CIPPUserOneDrive.md)
  - [New-CIPPTemporaryAccessPass](./Docs/New-CIPPTemporaryAccessPass.md)
  - [New-CIPPUserOffboarding](./Docs/New-CIPPUserOffboarding.md)
  - [Remove-CIPPDeletedObject](./Docs/Remove-CIPPDeletedObject.md)
  - [Remove-CIPPUser](./Docs/Remove-CIPPUser.md)
  - [Reset-CIPPUserMFA](./Docs/Reset-CIPPUserMFA.md)
  - [Reset-CIPPUserPassword](./Docs/Reset-CIPPUserPassword.md)
  - [Restore-CIPPDeletedUser](./Docs/Restore-CIPPDeletedUser.md)
  - [Revoke-CIPPUserSessions](./Docs/Revoke-CIPPUserSessions.md)
  - [Send-CIPPPush](./Docs/Send-CIPPPush.md)
  - [Set-BECRemediate](./Docs/Set-BECRemediate.md)
  - [Set-CIPPPasswordNeverExpires](./Docs/Set-CIPPPasswordNeverExpires.md)
  - [Set-CIPPPerUserMFA](./Docs/Set-CIPPPerUserMFA.md)
  - [Set-CIPPSignInStatus](./Docs/Set-CIPPSignInStatus.md)
  - [Set-CIPPUser](./Docs/Set-CIPPUser.md)

## Security

- Compliance-DLP
  - [Get-CIPPDlpCompliancePolicy](./Docs/Get-CIPPDlpCompliancePolicy.md)
  - [Get-CIPPDlpCompliancePolicyTemplates](./Docs/Get-CIPPDlpCompliancePolicyTemplates.md)
- Compliance-Retention
  - [Get-CIPPRetentionCompliancePolicy](./Docs/Get-CIPPRetentionCompliancePolicy.md)
  - [Get-CIPPRetentionCompliancePolicyTemplates](./Docs/Get-CIPPRetentionCompliancePolicyTemplates.md)
- Compliance-SensitivityLabel
  - [Get-CIPPSensitivityLabel](./Docs/Get-CIPPSensitivityLabel.md)
  - [Get-CIPPSensitivityLabelTemplates](./Docs/Get-CIPPSensitivityLabelTemplates.md)
- Compliance-SIT
  - [Get-CIPPSensitiveInfoType](./Docs/Get-CIPPSensitiveInfoType.md)
  - [Get-CIPPSensitiveInfoTypeRulePackage](./Docs/Get-CIPPSensitiveInfoTypeRulePackage.md)
  - [Get-CIPPSensitiveInfoTypeTemplates](./Docs/Get-CIPPSensitiveInfoTypeTemplates.md)
- Defender
  - [Get-CIPPDefenderOnboarding](./Docs/Get-CIPPDefenderOnboarding.md)
  - [Get-CIPPDefenderState](./Docs/Get-CIPPDefenderState.md)
  - [Get-CIPPDefenderTVM](./Docs/Get-CIPPDefenderTVM.md)
  - [Get-CIPPSafeLinksPolicyTemplates](./Docs/Get-CIPPSafeLinksPolicyTemplates.md)
  - [Remove-CIPPSafeLinksPolicyTemplate](./Docs/Remove-CIPPSafeLinksPolicyTemplate.md)
- Incidents
  - [Get-CIPPAlertsList](./Docs/Get-CIPPAlertsList.md)
  - [Get-CIPPAlertsQueue](./Docs/Get-CIPPAlertsQueue.md)
  - [Get-CIPPIncidentList](./Docs/Get-CIPPIncidentList.md)
- Reports
  - [Get-CIPPBreachesAccount](./Docs/Get-CIPPBreachesAccount.md)
  - [Get-CIPPBreachesTenant](./Docs/Get-CIPPBreachesTenant.md)
  - [Get-CIPPBreachSearch](./Docs/Get-CIPPBreachSearch.md)
  - [Get-CIPPDeviceCompliance](./Docs/Get-CIPPDeviceCompliance.md)
  - [Get-CIPPSecureScore](./Docs/Get-CIPPSecureScore.md)
- Safe-Links-Policy
  - [Get-CIPPSafeLinksPolicy](./Docs/Get-CIPPSafeLinksPolicy.md)
  - [Get-CIPPSafeLinksPolicyDetails](./Docs/Get-CIPPSafeLinksPolicyDetails.md)
  - [Get-CIPPSafeLinksPolicyTemplateDetails](./Docs/Get-CIPPSafeLinksPolicyTemplateDetails.md)

## Settings

- [Invoke-CIPPSchedulerBillingRun](./Docs/Invoke-CIPPSchedulerBillingRun.md)

## Teams

- Voice
  - [Get-CIPPTeamsLisLocation](./Docs/Get-CIPPTeamsLisLocation.md)

## Teams-Sharepoint

- OneDrive
  - [Get-CIPPOneDriveList](./Docs/Get-CIPPOneDriveList.md)
  - [Set-CIPPOneDrivePerms](./Docs/Set-CIPPOneDrivePerms.md)
  - [Set-CIPPOneDriveShortCut](./Docs/Set-CIPPOneDriveShortCut.md)
- Sharepoint
  - [Add-CIPPSharePointSite](./Docs/Add-CIPPSharePointSite.md)
  - [Get-CIPPDeletedSites](./Docs/Get-CIPPDeletedSites.md)
  - [Get-CIPPSharePointExternalUsers](./Docs/Get-CIPPSharePointExternalUsers.md)
  - [Get-CIPPSharePointQuota](./Docs/Get-CIPPSharePointQuota.md)
  - [Get-CIPPSharePointSharing](./Docs/Get-CIPPSharePointSharing.md)
  - [Get-CIPPSharePointSites](./Docs/Get-CIPPSharePointSites.md)
  - [Get-CIPPSiteLibraries](./Docs/Get-CIPPSiteLibraries.md)
  - [Get-CIPPSiteMembers](./Docs/Get-CIPPSiteMembers.md)
  - [Get-CIPPSiteProperties](./Docs/Get-CIPPSiteProperties.md)
  - [Get-CIPPSiteRecycleBin](./Docs/Get-CIPPSiteRecycleBin.md)
  - [Get-CIPPSPOVersionCleanup](./Docs/Get-CIPPSPOVersionCleanup.md)
  - [Remove-CIPPSharePointSite](./Docs/Remove-CIPPSharePointSite.md)
  - [Set-CIPPSharePointSiteAdmin](./Docs/Set-CIPPSharePointSiteAdmin.md)
  - [Set-CIPPSharePointSiteMembers](./Docs/Set-CIPPSharePointSiteMembers.md)
- Teams
  - [Add-CIPPTeam](./Docs/Add-CIPPTeam.md)
  - [Get-CIPPTeams](./Docs/Get-CIPPTeams.md)
  - [Get-CIPPTeamsActivity](./Docs/Get-CIPPTeamsActivity.md)
  - [Get-CIPPTeamsVoice](./Docs/Get-CIPPTeamsVoice.md)
- [Get-CIPPSharepointAdminUrl](./Docs/Get-CIPPSharepointAdminUrl.md)

## Tenant

- Administration
  - [Get-CIPPAppConsentReqs](./Docs/Get-CIPPAppConsentReqs.md)
  - [Get-CIPPDomains](./Docs/Get-CIPPDomains.md)
  - [Get-CIPPOffboardTenants](./Docs/Get-CIPPOffboardTenants.md)
  - [Get-CIPPTenantOnboarding](./Docs/Get-CIPPTenantOnboarding.md)
  - [Remove-CIPPTenantAllowBlockList](./Docs/Remove-CIPPTenantAllowBlockList.md)
  - [Set-CIPPAuthenticationMethod](./Docs/Set-CIPPAuthenticationMethod.md)
- Conditional
  - [Get-CIPPCAPolicies](./Docs/Get-CIPPCAPolicies.md)
  - [Get-CIPPCATemplates](./Docs/Get-CIPPCATemplates.md)
  - [Get-CIPPNamedLocations](./Docs/Get-CIPPNamedLocations.md)
  - [Remove-CIPPCAPolicy](./Docs/Remove-CIPPCAPolicy.md)
  - [Remove-CIPPCATemplate](./Docs/Remove-CIPPCATemplate.md)
  - [Set-CIPPCAPolicy](./Docs/Set-CIPPCAPolicy.md)
- GDAP
  - [Get-CIPPGDAPContracts](./Docs/Get-CIPPGDAPContracts.md)
  - [Get-CIPPGDAPInvite](./Docs/Get-CIPPGDAPInvite.md)
  - [Get-CIPPGDAPRelationships](./Docs/Get-CIPPGDAPRelationships.md)
  - [Get-CIPPGDAPRoles](./Docs/Get-CIPPGDAPRoles.md)
  - [Get-CIPPGDAPServicePrincipals](./Docs/Get-CIPPGDAPServicePrincipals.md)
  - [Get-CIPPResellerRelationshipLink](./Docs/Get-CIPPResellerRelationshipLink.md)
  - [New-CIPPGDAPInvite](./Docs/New-CIPPGDAPInvite.md)
  - [Remove-CIPPGDAPRelationship](./Docs/Remove-CIPPGDAPRelationship.md)
- Reports
  - [Get-CIPPGraphReports](./Docs/Get-CIPPGraphReports.md)
  - [Get-CIPPLicenses](./Docs/Get-CIPPLicenses.md)
  - [Get-CIPPLicensesReport](./Docs/Get-CIPPLicensesReport.md)
  - [Get-CIPPOAuthApps](./Docs/Get-CIPPOAuthApps.md)
  - [Get-CIPPServiceHealth](./Docs/Get-CIPPServiceHealth.md)
  - [Get-CIPPTestReports](./Docs/Get-CIPPTestReports.md)
  - [Get-CIPPTestResultsTenants](./Docs/Get-CIPPTestResultsTenants.md)
  - [Get-CIPPTests](./Docs/Get-CIPPTests.md)
- Standards
  - [Get-CIPPAgent365PackageDetail](./Docs/Get-CIPPAgent365PackageDetail.md)
  - [Get-CIPPAgent365Packages](./Docs/Get-CIPPAgent365Packages.md)
  - [Get-CIPPCopilotSettings](./Docs/Get-CIPPCopilotSettings.md)
  - [Get-CIPPCopilotUsage](./Docs/Get-CIPPCopilotUsage.md)
  - [Get-CIPPDomainAnalyser](./Docs/Get-CIPPDomainAnalyser.md)
  - [Get-CIPPDomainAnalyserList](./Docs/Get-CIPPDomainAnalyserList.md)
  - [Get-CIPPDomainHealth](./Docs/Get-CIPPDomainHealth.md)
  - [Get-CIPPShadowAI](./Docs/Get-CIPPShadowAI.md)
  - [Get-CIPPStandards](./Docs/Get-CIPPStandards.md)
  - [Get-CIPPStandardsCompare](./Docs/Get-CIPPStandardsCompare.md)
  - [Get-CIPPStandardsCurrentState](./Docs/Get-CIPPStandardsCurrentState.md)
  - [Get-CIPPStandardTemplates](./Docs/Get-CIPPStandardTemplates.md)
  - [Get-CIPPTenantAlignment](./Docs/Get-CIPPTenantAlignment.md)
  - [Get-CIPPTenantDrift](./Docs/Get-CIPPTenantDrift.md)
  - [Remove-CIPPStandardTemplate](./Docs/Remove-CIPPStandardTemplate.md)
  - [Set-CIPPStandardsRun](./Docs/Set-CIPPStandardsRun.md)
  - [Start-CIPPDomainAnalyser](./Docs/Start-CIPPDomainAnalyser.md)
- Tools
  - [Get-CIPPExternalGEOIPLookup](./Docs/Get-CIPPExternalGEOIPLookup.md)
  - [Get-CIPPExternalTenantInfo](./Docs/Get-CIPPExternalTenantInfo.md)
  - [Get-CIPPGraphRequest](./Docs/Get-CIPPGraphRequest.md)
- Alerts
  - [Get-CIPPAlerts](./Docs/Get-CIPPAlerts.md)
  - [Get-CIPPAuditLog](./Docs/Get-CIPPAuditLog.md)
  - [Get-CIPPAuditLogCoverage](./Docs/Get-CIPPAuditLogCoverage.md)
  - [Remove-CIPPQueuedAlert](./Docs/Remove-CIPPQueuedAlert.md)
- Applications
  - [Get-CIPPAppApprovalTemplates](./Docs/Get-CIPPAppApprovalTemplates.md)
  - [Get-CIPPAppRegistrations](./Docs/Get-CIPPAppRegistrations.md)
  - [Get-CIPPEnterpriseApplications](./Docs/Get-CIPPEnterpriseApplications.md)
- Licenses
  - [Get-CIPPCSPLicenses](./Docs/Get-CIPPCSPLicenses.md)
  - [Get-CIPPCSPSku](./Docs/Get-CIPPCSPSku.md)
- Tenant
  - [Clear-CIPPTenantCapabilitiesCache](./Docs/Clear-CIPPTenantCapabilitiesCache.md)
  - [Get-CIPPADConnectStatus](./Docs/Get-CIPPADConnectStatus.md)
  - [Get-CIPPCustomVariables](./Docs/Get-CIPPCustomVariables.md)
  - [Get-CIPPOrg](./Docs/Get-CIPPOrg.md)
  - [Get-CIPPPartnerRelationships](./Docs/Get-CIPPPartnerRelationships.md)
  - [Get-CIPPTenantDetails](./Docs/Get-CIPPTenantDetails.md)
  - [Get-CIPPTenants](./Docs/Get-CIPPTenants.md)
  - [Remove-CIPPCustomVariable](./Docs/Remove-CIPPCustomVariable.md)
  - [Set-CIPPCustomVariable](./Docs/Set-CIPPCustomVariable.md)

## Invoke-CIPPRestMethod

- [Invoke-CIPPRestMethod](./Docs/Invoke-CIPPRestMethod.md)

## Set-CIPPAPIDetails

- [Set-CIPPAPIDetails](./Docs/Set-CIPPAPIDetails.md)

##Special Thanks

Special thanks to @KelvinTegelaar, @JohnDuprey, @rvdwegen and @Jr7468. I Could not have got this far without you!
