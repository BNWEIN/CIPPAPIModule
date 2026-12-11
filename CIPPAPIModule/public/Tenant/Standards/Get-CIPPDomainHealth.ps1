<#
.SYNOPSIS
Gets the domain health information for a specified domain.

.DESCRIPTION
The Get-CIPPDomainHealth function retrieves domain health information for a specified domain using the CIPP API. It supports various actions such as reading WHOIS records, NS records, MX records, SPF records, DMARC policies, DKIM records, testing DNSSEC, and testing MTA-STS.

.PARAMETER DomainName
Specifies the name of the domain for which to retrieve the health information.

.PARAMETER Action
Specifies the action to perform for retrieving the domain health information. Valid values are:
- ReadWhoisRecord: Retrieves the WHOIS record for the domain.
- ReadNSRecord: Retrieves the NS record for the domain.
- ReadMXRecord: Retrieves the MX record for the domain.
- ReadSpfRecord: Retrieves the SPF record for the domain.
- ReadDmarcPolicy: Retrieves the DMARC policy for the domain.
- ReadDkimRecord: Retrieves the DKIM record for the domain.
- TestDNSSEC: Tests DNSSEC for the domain.
- TestMtaSts: Tests MTA-STS for the domain.
- TestHttpsCertificate: Tests the HTTPS certificate of the domain's subdomains.
- ReadAutoDiscover: Retrieves the Autodiscover record for the domain.
- ListDomainInfo: Returns the domain's stored Domain Analyser row.
- GetDkimSelectors: Returns the DKIM selectors stored for the domain.

.PARAMETER Selector
ReadDkimRecord only: DKIM selectors to check (comma-separated). If you have Tenant.DomainAnalyser.ReadWrite, the backend also saves them as the domain's stored selectors, replacing what was stored. Without that permission the given selectors are still checked, just not saved.

.PARAMETER ExpectedInclude
ReadSpfRecord only: an include the SPF record is expected to contain.

.PARAMETER Record
ReadSpfRecord only: an SPF record to validate instead of the one published in DNS.

.PARAMETER Subdomains
TestHttpsCertificate only: subdomains to test (comma-separated). Defaults to www server-side.

.PARAMETER ExpectedTarget
ReadAutoDiscover only: the target the Autodiscover record is expected to point to.

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.onmicrosoft.com" -Action "ReadWhoisRecord"
Retrieves the WHOIS record for the domain "contoso.onmicrosoft.com".

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.onmicrosoft.com" -Action "TestDNSSEC"
Tests DNSSEC for the domain "contoso.onmicrosoft.com".

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadSpfRecord" -ExpectedInclude "spf.protection.outlook.com"
Reads the SPF record of "contoso.com" and checks that it includes spf.protection.outlook.com.

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadDkimRecord" -Selector "selector1,selector2"
Reads the DKIM records for the selectors selector1 and selector2, and stores them as the domain's selectors when you have write access to the Domain Analyser.

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.com" -Action "TestHttpsCertificate" -Subdomains "www,mail"
Tests the HTTPS certificates of www.contoso.com and mail.contoso.com.

.EXAMPLE
PS> Get-CIPPDomainHealth -DomainName "contoso.com" -Action "ReadAutoDiscover" -ExpectedTarget "autodiscover.outlook.com"
Reads the Autodiscover record and checks that it points to autodiscover.outlook.com.

#>

function Get-CIPPDomainHealth {
    [CmdletBinding()]
    Param(
        [Parameter(Mandatory = $true)]
        [string]$DomainName,
        [Parameter(Mandatory = $true)]
        [ValidateSet('ReadWhoisRecord', 'ReadNSRecord', 'ReadMXRecord', 'ReadSpfRecord', 'ReadDmarcPolicy', 'ReadDkimRecord', 'TestDNSSEC', 'TestMtaSts', 'TestHttpsCertificate', 'ReadAutoDiscover', 'ListDomainInfo', 'GetDkimSelectors')]
        [string]$Action,
        [Parameter(Mandatory = $false)]
        [string]$Selector,
        [Parameter(Mandatory = $false)]
        [string]$ExpectedInclude,
        [Parameter(Mandatory = $false)]
        [string]$Record,
        [Parameter(Mandatory = $false)]
        [string]$Subdomains,
        [Parameter(Mandatory = $false)]
        [string]$ExpectedTarget
    )

    Write-Verbose "Getting Domain Health for $DomainName with action $Action"

    $endpoint = '/api/listdomainhealth'
    $params = @{
        Domain = $DomainName
        Action = $action
    }
    foreach ($key in 'Selector', 'ExpectedInclude', 'Record', 'Subdomains', 'ExpectedTarget') {
        if ($PSBoundParameters.ContainsKey($key)) { $params[$key] = $PSBoundParameters[$key] }
    }

    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}