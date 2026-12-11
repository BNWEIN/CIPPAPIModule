# Get-CIPPWorkerHealth
## SYNOPSIS
Retrieves health status and diagnostics for CIPP background worker processes.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListWorkerHealth. Only the parameters you pass are sent,
so the backend defaults apply to the rest.
# PARAMETERS

## **-Priority**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The new priority for the ChangePriority action.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
What to return: Snapshot (default server-side), Summary, Pool, History, Startup, Jobs, Runs, CacheDiag or MemoryDetail. CancelJob, CancelRun, DeleteJob and ChangePriority change worker state.

  ## **-Minutes**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
History range in minutes for the History action. Defaults to 60 server-side.

  ## **-PoolType**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Worker pool for the Pool action. Defaults to http server-side.

  ## **-Limit**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Maximum number of jobs for the Jobs action. Defaults to 100 server-side.

  ## **-JobID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The job for the CancelJob, DeleteJob and ChangePriority actions.

  ## **-MaxPoints**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Maximum number of data points for the History action.

  ## **-RunName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Filters the Jobs action to one run, or names the run for the CancelRun action.

  ## **-Status**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Filters the Jobs action by job status.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPWorkerHealth
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPWorkerHealth -Action 'History' -Minutes 30 -MaxPoints 50
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPWorkerHealth -Action 'Jobs' -Limit 10
```

