# Remove-CIPPQueue
## SYNOPSIS
Clears the whole CIPP queue history.
## DESCRIPTION
The Remove-CIPPQueue function deletes every queue entry and all task records, for all tenants.
The CIPP API cannot remove a single entry. You are asked to confirm before anything is deleted.
# PARAMETERS

## **-WhatIf**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \


  ## **-Confirm**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \


 #### EXAMPLE 1
```powershell
PS > Remove-CIPPQueue
```
 #### EXAMPLE 2
```powershell
PS > Remove-CIPPQueue -Confirm:$false
```

