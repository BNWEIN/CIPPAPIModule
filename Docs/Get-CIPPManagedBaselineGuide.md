# Get-CIPPManagedBaselineGuide
## SYNOPSIS
Gets the implementation guide for a managed baseline.
## DESCRIPTION
Retrieves the implementation guide CyberDrain ships with a managed baseline via the CIPP API endpoint
/api/ListManagedBaselineGuide: an overview, and per stage the guidance, the communication examples and the
standards in it. Identify the baseline with exactly one of -Id, -RequestId or -Guid. Not tenant-scoped.
# PARAMETERS

## **-Id**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The id of a baseline CyberDrain publishes (id on Get-CIPPManagedBaselineTemplates rows).

  ## **-RequestId**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The id of a custom baseline request (requestId on Get-CIPPManagedBaselineRequests rows).

  ## **-Guid**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The GUID of a managed baseline already added to this instance (GUID on Get-CIPPBaselines rows).

 #### EXAMPLE 1
```powershell
Get-CIPPManagedBaselineGuide -Id '<id>'
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPManagedBaselineGuide -Guid '7c4d1d55-0a4f-4c1e-9b7e-2f3b0b8e6a11'
```
