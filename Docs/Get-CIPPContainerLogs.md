# Get-CIPPContainerLogs
## SYNOPSIS
Retrieves container logs for the CIPP backend process.
## DESCRIPTION
Retrieves data from the CIPP API endpoint /api/ListContainerLogs. Only the parameters you pass are sent,
so the backend defaults apply to the rest.
# PARAMETERS

## **-File**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The File value sent to the CIPP API.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
What to do: ReadLog (default server-side), SearchAll, Query, ListFiles or GetInfo.

  ## **-Tail**
> ![Foo](https://img.shields.io/badge/Type-Int32-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-0-Blue?color=5547a8)\
Number of lines to return for ReadLog and SearchAll. Defaults to 500 server-side, 0 returns all lines.

  ## **-From**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The From value sent to the CIPP API.

  ## **-Query**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The log query to run, such as 'where Level == "ERR" | take 100'. Only used with -Action Query.

  ## **-Regex**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Regex value sent to the CIPP API.

  ## **-Search**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Search value sent to the CIPP API.

  ## **-Level**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Level value sent to the CIPP API.

  ## **-Exclude**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The Exclude value sent to the CIPP API.

  ## **-SortDesc**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
The SortDesc value sent to the CIPP API.

  ## **-To**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
The To value sent to the CIPP API.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPContainerLogs
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPContainerLogs -Action 'SearchAll' -Search 'timeout' -Level 'ERR' -Tail 100
```

