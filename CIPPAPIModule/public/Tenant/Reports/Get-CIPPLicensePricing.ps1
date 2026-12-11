<#
.SYNOPSIS
    Lists the resolved monthly price for every known license SKU.
.DESCRIPTION
    Retrieves license prices via the CIPP API endpoint /api/ListLicensePricing: MSP price overrides merged over
    the shipped MSRP estimates. Each row carries a Source of Override, Estimate or Unknown, and the response also
    lists the currencies present in the price data. Not tenant-scoped.
.PARAMETER Currency
    Currency to resolve prices in (ISO code); defaults to USD server-side.
.EXAMPLE
    Get-CIPPLicensePricing
.EXAMPLE
    Get-CIPPLicensePricing -Currency 'EUR'
#>
function Get-CIPPLicensePricing {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Currency
    )

    Write-Verbose 'Getting license pricing'

    $endpoint = '/api/ListLicensePricing'
    $params = @{
        currency = $Currency
    }
    Invoke-CIPPRestMethod -Endpoint $endpoint -Params $params
}
