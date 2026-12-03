# Get-CIPPQueueProgress
## SYNOPSIS
Reports the combined progress of several CIPP background queues.
## DESCRIPTION
Calls /api/ListCippQueues. Returns Queues (each queue as Get-CIPPQueue reports it, plus its
QueueId), MissingQueueIds (ids that were not found) and a Summary rolled up across the set
(task counts, PercentComplete, IsComplete and the least complete Status).
# PARAMETERS

## **-QueueIds**
> ![Foo](https://img.shields.io/badge/Type-String[]-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The queue ids to report on.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPQueueProgress -QueueIds '1b2c3d4e-...', '5f6a7b8c-...'
```
