# Get-CIPPHVEAccounts
## SYNOPSIS
Retrieves High Volume Email (HVE) accounts for a specified customer tenant.
## DESCRIPTION
The Get-CIPPHVEAccounts function retrieves High Volume Email (HVE) accounts for a specified customer tenant by making a REST API call to the "/api/ListHVEAccounts" endpoint. It can query live data or cached report database data when UseReportDB is specified.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The customer tenant ID or default domain name for which to retrieve HVE accounts.

  ## **-UseReportDB**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
When specified, retrieves HVE accounts from the CIPP report database cache instead of live data. Use 'AllTenants' with this switch for cached cross-tenant data.

  ## **-Identity**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
Returns the live details of one HVE account (reply-to address, billing policy, SMTP settings) instead of the list. Takes precedence over -UseReportDB.

  ## **-ListBillingPolicies**
> ![Foo](https://img.shields.io/badge/Type-SwitchParameter-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) ![Foo](https://img.shields.io/badge/DefaultValue-False-Blue?color=5547a8)\
Returns the tenant's HVE billing policies instead of accounts. Takes precedence over -Identity and -UseReportDB.

 #### EXAMPLE 1
```powershell
PS > Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com"
```
 #### EXAMPLE 2
```powershell
PS > Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -UseReportDB
```
 #### EXAMPLE 3
```powershell
PS > Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -Identity "hve@contoso.com"
```
 #### EXAMPLE 4
```powershell
PS > Get-CIPPHVEAccounts -CustomerTenantID "contoso.onmicrosoft.com" -ListBillingPolicies
```

