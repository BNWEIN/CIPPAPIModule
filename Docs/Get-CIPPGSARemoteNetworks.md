# Get-CIPPGSARemoteNetworks
## SYNOPSIS
Gets the Global Secure Access remote networks of a tenant.
## DESCRIPTION
Calls the /api/ListGSARemoteNetworks endpoint. Returns the tenant's remote networks (branch sites), read
live, with the traffic forwarding profiles each one uses and its device links. Device links are returned
without their tunnel configuration, which holds the VPN pre-shared key.
# PARAMETERS

## **-CustomerTenantID**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
The tenant to read (domain or GUID).

 #### EXAMPLE 1
```powershell
PS > Get-CIPPGSARemoteNetworks -CustomerTenantID 'contoso.onmicrosoft.com'
```
