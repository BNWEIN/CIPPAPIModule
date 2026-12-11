# Get-CIPPDomainHealth
## SYNOPSIS
Gets the domain health information for a specified domain.
## DESCRIPTION
The Get-CIPPDomainHealth function retrieves domain health information for a specified domain using the CIPP API. It supports various actions such as reading WHOIS records, NS records, MX records, SPF records, DMARC policies, DKIM records, testing DNSSEC, and testing MTA-STS.
# PARAMETERS

## **-DomainName**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the name of the domain for which to retrieve the health information.

  ## **-Action**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-TRUE-Red?) \
Specifies the action to perform for retrieving the domain health information. Valid values are: - ReadWhoisRecord: Retrieves the WHOIS record for the domain. - ReadNSRecord: Retrieves the NS record for the domain. - ReadMXRecord: Retrieves the MX record for the domain. - ReadSpfRecord: Retrieves the SPF record for the domain. - ReadDmarcPolicy: Retrieves the DMARC policy for the domain. - ReadDkimRecord: Retrieves the DKIM record for the domain. - TestDNSSEC: Tests DNSSEC for the domain. - TestMtaSts: Tests MTA-STS for the domain. - TestHttpsCertificate: Tests the HTTPS certificate of the domain's subdomains. - ReadAutoDiscover: Retrieves the Autodiscover record for the domain. - ListDomainInfo: Returns the domain's stored Domain Analyser row. - GetDkimSelectors: Returns the DKIM selectors stored for the domain.

  ## **-Selector**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
ReadDkimRecord only: DKIM selectors to check (comma-separated). If you have Tenant.DomainAnalyser.ReadWrite, the backend also saves them as the domain's stored selectors, replacing what was stored. Without that permission the given selectors are still checked, just not saved.

  ## **-ExpectedInclude**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
ReadSpfRecord only: an include the SPF record is expected to contain.

  ## **-Record**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
ReadSpfRecord only: an SPF record to validate instead of the one published in DNS.

  ## **-Subdomains**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
TestHttpsCertificate only: subdomains to test (comma-separated). Defaults to www server-side.

  ## **-ExpectedTarget**
> ![Foo](https://img.shields.io/badge/Type-String-Blue?) ![Foo](https://img.shields.io/badge/Mandatory-FALSE-Green?) \
ReadAutoDiscover only: the target the Autodiscover record is expected to point to.

 #### EXAMPLE 1
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.onmicrosoft.com" -Action "ReadWhoisRecord"
```
 #### EXAMPLE 2
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.onmicrosoft.com" -Action "TestDNSSEC"
```
 #### EXAMPLE 3
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadSpfRecord" -ExpectedInclude "spf.protection.outlook.com"
```
 #### EXAMPLE 4
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadDkimRecord" -Selector "selector1,selector2"
```
 #### EXAMPLE 5
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.com" -Action "TestHttpsCertificate" -Subdomains "www,mail"
```
 #### EXAMPLE 6
```powershell
PS>Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadAutoDiscover" -ExpectedTarget "autodiscover.outlook.com"
```

