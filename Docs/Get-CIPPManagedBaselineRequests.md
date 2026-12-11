# Get-CIPPManagedBaselineRequests
## SYNOPSIS
Lists the custom baselines requested from CyberDrain.
## DESCRIPTION
Retrieves the custom baselines requested from CyberDrain through the Managed Baselines integration, with their
status, via the CIPP API endpoint /api/ListManagedBaselineRequests. With -RequestId it returns exactly what was
sent to CyberDrain for that request; adding -IncludeBaseline returns the baseline CyberDrain delivered, in the
shape the baseline editor loads. Not tenant-scoped.
# PARAMETERS

## **-RequestId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The id of one request (requestId on the list rows).

  ## **-IncludeBaseline**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
With -RequestId, return the baseline CyberDrain delivered for that request instead of what was sent.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPManagedBaselineRequests
```
 #### EXAMPLE 2
```powershell
Get-CIPPManagedBaselineRequests -RequestId '<requestId>' -IncludeBaseline
```
