# Remove-CIPPTeamsVoicePhoneNumberAssignment
## SYNOPSIS
Unassigns a Teams phone number from a user or resource account.
## DESCRIPTION
The Remove-CIPPTeamsVoicePhoneNumberAssignment function unassigns a phone number in the specified customer tenant through the Teams administration Graph API, via the CIPP API endpoint /api/ExecRemoveTeamsVoicePhoneNumberAssignment. The unassignment is asynchronous.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant the phone number belongs to (domain or GUID). This parameter is mandatory.

  ## **-PhoneNumber**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The phone number to unassign, as listed by Get-CIPPTeamsVoice. This parameter is mandatory.

  ## **-PhoneNumberType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The number type, e.g. DirectRouting, CallingPlan or OperatorConnect (as listed by Get-CIPPTeamsVoice). Other values are passed to Graph unchanged. This parameter is mandatory.

  ## **-AssignedTo**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The user or resource account the number is assigned to. Only used in the result message and log.

 #### EXAMPLE 1
```powershell
PS > Remove-CIPPTeamsVoicePhoneNumberAssignment -CustomerTenantID "contoso.onmicrosoft.com" -PhoneNumber "+4512345678" -PhoneNumberType "CallingPlan" -AssignedTo "user@contoso.com"

Unassigns +4512345678 from user@contoso.com.
```
