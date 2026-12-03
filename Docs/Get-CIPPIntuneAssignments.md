# Get-CIPPIntuneAssignments
## SYNOPSIS
Lists the Intune assignments that apply to one user, group or device.
## DESCRIPTION
Shows every Intune policy, app, script and enrollment profile assigned to a user, group or Intune device, and
whether it applies, is excluded or depends on an assignment filter, via the CIPP API endpoint
/api/ListIntuneAssignments. Policies come from the Intune reporting cache; group memberships are read live.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to query (domain or GUID).

  ## **-Type**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
What to look up: user, group or device.

  ## **-Id**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The user's id or UPN, the group's id, or the Intune managed device id.

  ## **-IncludeNested**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Group lookups only: also include assignments to the groups this group is nested in.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPIntuneAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -Type user -Id 'user@contoso.com'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPIntuneAssignments -CustomerTenantID 'contoso.onmicrosoft.com' -Type group -Id '3f1c2b4a-0000-0000-0000-000000000000' -IncludeNested
```
